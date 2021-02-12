From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dbus: support dbus-broker
Date: Fri, 12 Feb 2021 10:48:08 +0000
Message-ID: <112879.c778121779@nixpkgs.nixlore.dev>
In-Reply-To: <112879@nixpkgs.nixlore.dev>
References: <112879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112879#issuecomment-778121779
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to add `CAP_AUDIT_WRITE` https://github.com/bus1/dbus-broker/blob/f596efcaa294f4d9b656385379373b1f60eef718/src/util/audit.c#L39 https://github.com/bus1/dbus-broker/issues/239 somewhere
