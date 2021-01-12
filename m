From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.tmpOnTmpfs fails to mount
Date: Tue, 12 Jan 2021 15:48:28 +0000
Message-ID: <109118.c758748177@nixpkgs.nixlore.dev>
In-Reply-To: <109118@nixpkgs.nixlore.dev>
References: <109118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109118#issuecomment-758748177
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks very much for the info. I forgot to check PRs and probably wouldn't have figured out which one to look out for otherwise.
Just a minor correction regarding the systemd option, but seems like it should be:
```
systemd.additionalUpstreamSystemUnits = [ "tmp.mount" ];
```
I guess I'll close this issue and follow the PRs, thanks.
