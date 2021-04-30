From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: backblaze-b2 fails to build on nixpkgs unstable
Date: Fri, 30 Apr 2021 08:51:03 +0000
Message-ID: <121221.c829946715@nixpkgs.nixlore.dev>
In-Reply-To: <121221@nixpkgs.nixlore.dev>
References: <121221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121221#issuecomment-829946715
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look. We have to update `backblaze-b2`, because `b2sdk` was updated in nixpkgs. I'll try to make a PR
