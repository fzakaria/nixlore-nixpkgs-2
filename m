From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatoolkit=5F11:_cudatoolkit=5F11=5F4_?= =?utf-8?q?=E2=86=92_cudatoolkit=5F11=5F6?=
Date: Wed, 30 Mar 2022 18:18:45 +0000
Message-ID: <165021.c1083464013@nixpkgs.nixlore.dev>
In-Reply-To: <165021@nixpkgs.nixlore.dev>
References: <165021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165021#issuecomment-1083464013
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a great question... I have no idea! I've gotten weird results from nixpkgs-review in the past as well. My guess is that it's bc cudnn will mark itself broken if used with an incompatible cudatoolkit version. So it could be that packages were transitively marked broken as a result and not built. Problem being that they shouldn't have switched from working -> broken. 

Another thing I can't explain is why it didn't pick up pytorchWithCuda in your run of nixpkgs-review... I'm truly stumped.
