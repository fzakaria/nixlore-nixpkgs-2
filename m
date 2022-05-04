From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okteta, yakuake and pygtk leak dev packages in runtime
Date: Wed, 04 May 2022 06:30:26 +0000
Message-ID: <170486.c1116971868@nixpkgs.nixlore.dev>
In-Reply-To: <170486@nixpkgs.nixlore.dev>
References: <170486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170486#issuecomment-1116971868
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's due to how Qt works and how Qt is supported/packaged in Nixpkgs.

Am I missing something? I maintain a Qt-based package myself and don't use propagateBuildInputs yet it works just fine.
