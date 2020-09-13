From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 10:26:32 +0000
Message-ID: <97768.c691652730@nixpkgs.nixlore.dev>
In-Reply-To: <97768@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#issuecomment-691652730
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python3Packages` version of this now fails to build on linux or macos for me (and ofborg)
```
...
  Executing pipInstallPhase
  /build/google-resumable-media-0.7.1/dist /build/google-resumable-media-0.7.1
  Processing ./google_resumable_media-0.7.1-py2.py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement google-crc32c<0.2dev,>=0.1.0; python_version >= "3.5" (from google-resumable-media==0.7.1) (from versions: none)
  ERROR: No matching distribution found for google-crc32c<0.2dev,>=0.1.0; python_version >= "3.5" (from google-resumable-media==0.7.1)
```
