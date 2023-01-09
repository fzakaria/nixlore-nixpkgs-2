From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 09 Jan 2023 21:11:00 +0000
Message-ID: <119132.c1376320900@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1376320900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our monilizon currently frequently crashes on startup with the following error:

``` 
Jan 09 22:09:16 mobilizon systemd[1]: mobilizon.service: Consumed 9.859s CPU time, no IP traffic.
Jan 09 22:09:16 mobilizon systemd[1]: mobilizon.service: Scheduled restart job, restart counter is at 18569.
Jan 09 22:09:16 mobilizon systemd[1]: Stopped Mobilizon federated organization and mobilization platform.
Jan 09 22:09:16 mobilizon systemd[1]: mobilizon.service: Consumed 9.859s CPU time, no IP traffic.
Jan 09 22:09:16 mobilizon systemd[1]: Starting Mobilizon federated organization and mobilization platform...
Jan 09 22:09:29 mobilizon mobilizon_ctl[1432896]: ** (MatchError) no match of right hand side value: {:error, {:mobilizon, {{:shutdown, {:failed_to_start_child, :cache_feed, :invalid_hook}}, {Mobilizon, :start, [:normal, []]}}}}
Jan 09 22:09:29 mobilizon mobilizon_ctl[1432896]:     (mobilizon 2.1.0) lib/mix/tasks/mobilizon/common.ex:22: Mix.Tasks.Mobilizon.Common.start_mobilizon/0
Jan 09 22:09:29 mobilizon mobilizon_ctl[1432896]:     (mobilizon 2.1.0) lib/mix/tasks/mobilizon/ecto/migrate.ex:45: Mix.Tasks.Mobilizon.Ecto.Migrate.run/1
Jan 09 22:09:29 mobilizon mobilizon_ctl[1432896]:     (stdlib 3.17.2.1) erl_eval.erl:685: :erl_eval.do_apply/6
Jan 09 22:09:29 mobilizon mobilizon_ctl[1432896]:     (elixir 1.13.4) lib/code.ex:404: Code.validated_eval_string/3
Jan 09 22:09:29 mobilizon systemd[1]: mobilizon.service: Control process exited, code=exited, status=1/FAILURE
Jan 09 22:09:29 mobilizon systemd[1]: mobilizon.service: Failed with result 'exit-code'.
Jan 09 22:09:29 mobilizon systemd[1]: Failed to start Mobilizon federated organization and mobilization platform.
```

Do you know this error? Should we cherry-pick your wip branch? Are you going to update this PR in the near future?
