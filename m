From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Sat, 01 Apr 2023 09:11:05 +0000
Message-ID: <212799.c1492887912@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1492887912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One is for the camera, the other for the vision sensing controller. I don't think you actually need both.

Note that I had to copies files from the ivsc-driver over into the ipu-driver build. That could be the culprit.

https://github.com/NixOS/nixpkgs/pull/212799/files#diff-16caa0d6bb3233fd6904419a535861b204b336e74db2bbd74d09964381a8aac9R19-R25
