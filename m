From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway does not start with EGL_NOT_INITIALIZED error
Date: Mon, 28 Jun 2021 08:48:29 +0000
Message-ID: <128469.c869498005@nixpkgs.nixlore.dev>
In-Reply-To: <128469@nixpkgs.nixlore.dev>
References: <128469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128469#issuecomment-869498005
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you're hitting the issues described in https://github.com/NixOS/nixpkgs/pull/119558 and https://github.com/NixOS/nixpkgs/pull/120325. Try to make sure to use the same Nixpkgs revisions for NixOS and home-manager, that should fix it. This new limitation should likely also be mentioned in the home-manager documentation for Sway.
