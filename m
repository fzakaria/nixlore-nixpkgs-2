From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Mon, 27 Sep 2021 15:42:32 +0000
Message-ID: <134921.c927997490@nixpkgs.nixlore.dev>
In-Reply-To: <134921@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#issuecomment-927997490
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like darwin build needs: AppKit CoreFoundation CoreGraphics CoreText CoreVideo Foundation MediaPlayer QuartzCore Security

aarch64-linux build also failed, I don't know what the error messages mean, maybe it just doesn't support it
