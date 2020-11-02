From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sonobuoy: Version has no 'v' prefix which leads to the search for a non-existent image
Date: Mon, 02 Nov 2020 06:15:22 +0000
Message-ID: <102432.c720261029@nixpkgs.nixlore.dev>
In-Reply-To: <102432@nixpkgs.nixlore.dev>
References: <102432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102432#issuecomment-720261029
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anyone is stuck waiting for the fix to be merged, the current workaround is to manually pass `--sonobuoy-image` flag, i.e.
```
sonobuoy run --sonobuoy-image "sonobuoy/sonobuoy:v0.19.0"
```
```
sonobuoy gen --sonobuoy-image "sonobuoy/sonobuoy:v0.19.0"
```
