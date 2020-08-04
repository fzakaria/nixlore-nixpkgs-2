From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recursive: 1.052 -> 1.053
Date: Tue, 04 Aug 2020 08:49:36 +0000
Message-ID: <94639.c668470360@nixpkgs.nixlore.dev>
In-Reply-To: <94639@nixpkgs.nixlore.dev>
References: <94639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94639#issuecomment-668470360
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some hidden files in the output:

```
$ find results/recursive/ -name '.*'
results/recursive/share/fonts/opentype/._RecursiveMonoCslSt-Light.otf
results/recursive/share/fonts/opentype/._RecursiveMonoCslSt-ExtraBd.otf
results/recursive/share/fonts/opentype/._RecursiveMonoCslSt-Regular.otf
results/recursive/share/fonts/truetype/._Recursive_VF_1.053.ttf
results/recursive/share/fonts/truetype/._RecursiveSansCslSt-ExtraBd.ttf
results/recursive/share/fonts/truetype/._RecursiveSansLnrSt-Bold.ttf
results/recursive/share/fonts/truetype/._RecursiveMonoLnrSt-Light.ttf
results/recursive/share/fonts/woff2/._Recursive_VF_1.053--subset_range_english_basic.woff2
results/recursive/share/fonts/woff2/._Recursive_VF_1.053--subset-GF_latin_basic.woff2
```
