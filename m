From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi's urllib3 might be vulnerable to CVE-2021-33503
Date: Sat, 04 Jun 2022 20:51:17 +0000
Message-ID: <176270.c1146684023@nixpkgs.nixlore.dev>
In-Reply-To: <176270@nixpkgs.nixlore.dev>
References: <176270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176270#issuecomment-1146684023
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Straight `python` libs generally won't work as `kodi` packaging does a little wrapping. Certainly we could replicate this... but that would come at a bit of a maintenance cost too.
