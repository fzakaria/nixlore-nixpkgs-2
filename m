From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torchvision: `UserWarning: Failed to load image Python extension: .../image.so`
Date: Fri, 18 Nov 2022 01:27:39 +0000
Message-ID: <162286.c1319432077@nixpkgs.nixlore.dev>
In-Reply-To: <162286@nixpkgs.nixlore.dev>
References: <162286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162286#issuecomment-1319432077
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out (sorta): This happens when you have torchvision built against `pytorch` but you also have `pytorch-bin` somewhere in your PYTHONPATH
