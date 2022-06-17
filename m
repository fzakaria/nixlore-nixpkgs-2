From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utsushi: add tesseract to runtime
Date: Fri, 17 Jun 2022 18:45:39 +0000
Message-ID: <178014.c1159144975@nixpkgs.nixlore.dev>
In-Reply-To: <178014@nixpkgs.nixlore.dev>
References: <178014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178014#issuecomment-1159144975
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't solve the problem, unfortunately.
If I am interpreting the [strace](https://gist.github.com/esclear/71cee03b469c058277138445db085436#file-scanimage-strace-L540-L541) correctly, it's still trying to execute the `ocr-engine-getrotate` script.
