From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Sat, 09 Jul 2022 05:50:23 +0000
Message-ID: <146039.c1179485124@nixpkgs.nixlore.dev>
In-Reply-To: <146039@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#issuecomment-1179485124
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that sounds easy to fix, as it hints:
```
note: 'std::shared_ptr' is defined in header '<memory>'; did you forget to '#include <memory>'?
```
