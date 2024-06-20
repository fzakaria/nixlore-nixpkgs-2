From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Thu, 20 Jun 2024 08:32:12 +0000
Message-ID: <233265.c2180120982@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-2180120982
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can close this now, because https://github.com/NixOS/nixpkgs/pull/319047 makes Mesa/Darwin a separate code path, and https://github.com/NixOS/nixpkgs/pull/290421 should get rid of most of its usages.
