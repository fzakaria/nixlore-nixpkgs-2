From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 15:27:50 +0000
Message-ID: <230623.c2061549680@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2061549680
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's my dilemma, running the binaries manually (wazuh-control or wazuh-agentd) returns no errors and runs fine lol. I even did a `sed` in `ExecPreStart` to append `-ddd` extra debug options inside wazuh-control when it launches each daemon, nothing popped up in the logs. Maybe a path issue again, but calling with or without env makes no difference. I'll have to learn more about systemd to debug properly.

Thanks for the env variables lead. I suppose this is more suited to insert before the install phase, I'm just not sure how this works for configuration changes when a user, for example, changes the manager IP after the initial install.
