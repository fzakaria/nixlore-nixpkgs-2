From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl libhwy updates plus fixes
Date: Fri, 02 Dec 2022 09:04:37 +0000
Message-ID: <204030.c1334952931@nixpkgs.nixlore.dev>
In-Reply-To: <204030@nixpkgs.nixlore.dev>
References: <204030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204030#issuecomment-1334952931
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 875d77ca0328df20cb4db308b29ef77bb25749d8 `.library` is also supported. This would only be a problem if someone callPackages libhwy from another (older) nixpkgs revision.
I'll change it anyways.
