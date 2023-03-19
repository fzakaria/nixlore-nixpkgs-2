From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sun, 19 Mar 2023 19:36:33 +0000
Message-ID: <221321.c1475376005@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1475376005
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you don't have to use `DynamicUser`, or `DeviceAllow`. leaving out both `DeviceAllow` and `DevicePolicy` may work. maybe remove all hardenings except DynamicUser, keep SupplementaryGroups, and reapply all those that don't break it?
