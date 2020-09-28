From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs docs for fetchzip don't explain how the hash is calculated.
Date: Mon, 28 Sep 2020 15:47:16 +0000
Message-ID: <98981.c700118710@nixpkgs.nixlore.dev>
In-Reply-To: <98981@nixpkgs.nixlore.dev>
References: <98981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98981#issuecomment-700118710
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and then make a trivial "untar" builder

You can actually use a hook for that, no need for a separate builder.
