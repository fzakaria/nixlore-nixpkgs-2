From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: many python builds failing due to DeprecationWarning
Date: Sun, 24 Apr 2022 23:27:54 +0000
Message-ID: <170080.c1107938816@nixpkgs.nixlore.dev>
In-Reply-To: <170080@nixpkgs.nixlore.dev>
References: <170080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170080#issuecomment-1107938816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out jupyerlab-server failed because of something else and the error just didn't bubble up. Fixed in #170154.
