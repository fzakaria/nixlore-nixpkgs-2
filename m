From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jitsi-meet: Mitigate CVE-2021-44228
Date: Fri, 10 Dec 2021 10:08:03 +0000
Message-ID: <150021.c990805781@nixpkgs.nixlore.dev>
In-Reply-To: <150021@nixpkgs.nixlore.dev>
References: <150021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150021#issuecomment-990805781
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jitsi-videobridge2 uses Log4j, Jibri and Jicofo don't. I think it would make sense to restrict the change to jitsi-videobridge2 only.
