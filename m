From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Wed, 27 Apr 2022 13:46:26 +0000
Message-ID: <169645.c1111024517@nixpkgs.nixlore.dev>
In-Reply-To: <169645@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#issuecomment-1111024517
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, anyone who wants to use the software can do so without triggering this error, by using `yubihsm-shell --connector yhusb://` instead of relying on this buggy interaction between the `yubihsm-connector`.
