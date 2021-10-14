From: "airblag" <airblag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi-meet / jicofo uses old config file sip-communicator.properties (breaks secure domain auth)
Date: Thu, 14 Oct 2021 15:21:58 +0000
Message-ID: <141641.c943463419@nixpkgs.nixlore.dev>
In-Reply-To: <141641@nixpkgs.nixlore.dev>
References: <141641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141641#issuecomment-943463419
X-GitHub-Login: airblag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream just gave me some hints. new keys cannot be set within sip-communicator.properties :

https://community.jitsi.org/t/jicofo-dont-listen-connect-to-prosody-client-proxy-stable-15-apr/98290/9
