From: "buttergrillcorn" <buttergrillcorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth low energy devices stopped working on newer linux kernels (6.4)
Date: Thu, 08 Feb 2024 00:44:14 +0000
Message-ID: <242313.c1933180133@nixpkgs.nixlore.dev>
In-Reply-To: <242313@nixpkgs.nixlore.dev>
References: <242313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242313#issuecomment-1933180133
X-GitHub-Login: buttergrillcorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kelszo there might be fix for you [zmkfirmware/zmk#1487 (comment)](https://github.com/zmkfirmware/zmk/issues/1487#issuecomment-1836675169)

Thank you, finally found what's causing the issue after days of research.
I can confirm that after enabling the experimental features for ZMK does indeed fix the problem.
