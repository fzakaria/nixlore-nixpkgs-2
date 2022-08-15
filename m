From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mistune: 0.8.4 -> 2.0.4
Date: Mon, 15 Aug 2022 14:44:43 +0000
Message-ID: <186272.c1215095181@nixpkgs.nixlore.dev>
In-Reply-To: <186272@nixpkgs.nixlore.dev>
References: <186272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186272#issuecomment-1215095181
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this broke `python3Packages.nbconvert` (and thus, `python3Packages.jupyter`):
```
python3.10-nbconvert> ERROR: Could not find a version that satisfies the requirement mistune<2,>=0.8.1 (from nbconvert) (from versions: none)
python3.10-nbconvert> ERROR: No matching distribution found for mistune<2,>=0.8.1
```
