From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gitlab-container-registry: init at v3.66.0-gitlab
Date: Tue, 31 Jan 2023 09:27:51 +0000
Message-ID: <213552.c1410030935@nixpkgs.nixlore.dev>
In-Reply-To: <213552@nixpkgs.nixlore.dev>
References: <213552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213552#issuecomment-1410030935
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we introduce the new nixos service in this PR? I'm currently a bit undecided on this matter.

In either I still need to check if there are migration steps that need to be executed when switching to the gitlab version of the registry. 

There is also the matter of informing users about this change. I for example have changed the storage directory of the docker registry for my gitlab installation via the `services.dockerRegistry.storagePath` option. 

With that another "problem" comes to mind. We probably don't want both services to use the same default storage directory. Could we use the state version to default to a different directory?
