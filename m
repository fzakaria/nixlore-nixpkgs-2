From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: init at 0.0.1
Date: Mon, 01 Nov 2021 11:41:41 +0000
Message-ID: <144078.c956162811@nixpkgs.nixlore.dev>
In-Reply-To: <144078@nixpkgs.nixlore.dev>
References: <144078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144078#issuecomment-956162811
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirmed working with basic filtering/plugins/imports, however there is a small problem that has nothing to do with the derivation:
![image](https://user-images.githubusercontent.com/82953136/139666152-5e7e2d35-6b5d-48b7-9e3d-e29d29f29838.png)

tenacity seems to keep a plugin registry that references store paths, presumably until they are gc'ed
