From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: kate-21.08.3: 1 advisory [7.8]
Date: Thu, 14 Apr 2022 14:57:47 +0000
Message-ID: <166657.c1099273901@nixpkgs.nixlore.dev>
In-Reply-To: <166657@nixpkgs.nixlore.dev>
References: <166657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166657#issuecomment-1099273901
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Thanks for the patch. Pro tip for the next time: Adding the CVE identifier in the patch's name will stop a specific CVE from being reported again in the future.

Example:
```
(fetchpatch {
  url = "...";
  sha256 = "...";
  name = "CVE-2022-23853.patch";
})
```
