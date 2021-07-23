From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: nixos: stop defaulting to group "nogroup" for users
Date: Fri, 23 Jul 2021 19:32:33 +0000
Message-ID: <130649.c885869601@nixpkgs.nixlore.dev>
In-Reply-To: <130649@nixpkgs.nixlore.dev>
References: <130649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130649#issuecomment-885869601
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A warning could be fine as a transition period, but eventually it should error out. There is no sane (and secure!) default and that should be reflected in the type of the option.
