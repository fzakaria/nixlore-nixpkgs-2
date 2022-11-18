From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea doesn't work for user other than `gitea`
Date: Fri, 18 Nov 2022 10:35:22 +0000
Message-ID: <201672.c1319821005@nixpkgs.nixlore.dev>
In-Reply-To: <201672@nixpkgs.nixlore.dev>
References: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672#issuecomment-1319821005
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this would only fail if you change `services.gitea.user` to something other than `"gitea"`, no? When changing away from the default that other user of course has to exist.
