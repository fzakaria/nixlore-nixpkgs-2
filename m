From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala: Add tests, update script
Date: Tue, 08 Dec 2020 08:09:20 +0000
Message-ID: <102928.c740456978@nixpkgs.nixlore.dev>
In-Reply-To: <102928@nixpkgs.nixlore.dev>
References: <102928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102928#issuecomment-740456978
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @NeQuissimus, before this change we were able to call `scala_2_12.override { jre = … }`. However, this no longer works since `scala_2_12` no longer has an `override` attribute. What’s the recommended way of handling this?
