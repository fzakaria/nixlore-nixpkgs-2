From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 21 Aug 2025 02:05:45 +0000
Message-ID: <216245.c3208713778@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3208713778
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing you'd need to patch this line most likely :     
 https://github.com/EmixamPP/linux-enable-ir-emitter/blob/7e0a5209c08f7e8a3959b9ff08c72cf4d9d41011/meson.build#L49

Which would affect this one regarding the config :  https://github.com/EmixamPP/linux-enable-ir-emitter/blob/7e0a5209c08f7e8a3959b9ff08c72cf4d9d41011/src/meson.build#L15
