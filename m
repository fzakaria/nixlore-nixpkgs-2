From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hwi: reintroduce dropped dependencies
Date: Fri, 29 Jan 2021 23:16:57 +0000
Message-ID: <111183.c770099896@nixpkgs.nixlore.dev>
In-Reply-To: <111183@nixpkgs.nixlore.dev>
References: <111183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111183#issuecomment-770099896
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because upstream does not list them in their setup.py

HWI is common interface for accessing hardware wallets by different vendors. These deps need to be included, otherwise HWI is not able to work with these.
