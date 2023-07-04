From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Tue, 04 Jul 2023 01:40:09 +0000
Message-ID: <187032.c1619338386@nixpkgs.nixlore.dev>
In-Reply-To: <187032@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#issuecomment-1619338386
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something like
```
git fetch upstream staging:staging
git checkout staging
git checkout -b gradio_staging
git cherry-pick gradio-init~2 gradio-init~1 gradio-init~0
```
looking forward to this, feel free to post if you need anything.
(I went with creating a new branch, because master and staging can differ and that can create some problems sometimes. A git rebase could work just as well and might be easier, your mileage may vary).

you'll also need to select the base branch for this PR to be staging.
