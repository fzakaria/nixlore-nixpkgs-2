From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip missing modules.
Date: Mon, 01 Nov 2021 09:03:18 +0000
Message-ID: <114051.c956053883@nixpkgs.nixlore.dev>
In-Reply-To: <114051@nixpkgs.nixlore.dev>
References: <114051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114051#issuecomment-956053883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently sudo breaks it.

That is expected because sudo resets envs. You probably need to do something like ``sudo -E PATH=$PATH ....``.
