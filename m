From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ollama_0.0.17_=E2=86=92_0.0.19_(added_GPU_s?= =?utf-8?q?upport)?=
Date: Mon, 02 Oct 2023 18:41:58 +0000
Message-ID: <255934.c1743567343@nixpkgs.nixlore.dev>
In-Reply-To: <255934@nixpkgs.nixlore.dev>
References: <255934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255934#issuecomment-1743567343
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this in pre build

` LIBCUDART_PATH="${cudaPackages_12_2.cudatoolkit.lib}" `
