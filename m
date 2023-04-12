From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 12 Apr 2023 08:06:22 +0000
Message-ID: <225513.c1504843724@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1504843724
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much of an effort will it be to support darwin? I was thinking of using `julia-bin` package from Nixpkgs instead of `julia` which provides darwin support as well. On the first try I faced some issue with multiprocessing python library used in `extract_artifacts.py`, debugging that. 

Do you see any problem in using `julia-bin` instead of `julia`?
