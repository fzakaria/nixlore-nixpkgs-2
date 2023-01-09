From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cachix-agent: disable restartIfChanged
Date: Mon, 09 Jan 2023 16:36:11 +0000
Message-ID: <209884.c1375920684@nixpkgs.nixlore.dev>
In-Reply-To: <209884@nixpkgs.nixlore.dev>
References: <209884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209884#issuecomment-1375920684
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jan 09 14:39:01 krypton cachix[3696486]: [2023-01-09 13:39:01][agent.agent][Info][krypton][PID 3696486][ThreadId 4][main:Main cachix-deployment/Main.hs:103:13] Deploying #76: /nix/store/7rglx2n84867fbqx311igl62kl1xcpi9-nixos-system-krypton-22.11.20230108.8c54d84
Jan 09 14:39:27 krypton nixos[3696586]: switching to system configuration /nix/store/7rglx2n84867fbqx311igl62kl1xcpi9-nixos-system-krypton-22.11.20230108.8c54d84
Jan 09 14:39:27 krypton systemd[1]: Stopping Cachix Deploy Agent...
Jan 09 14:40:57 krypton systemd[1]: cachix-agent.service: State 'stop-sigterm' timed out. Killing.
Jan 09 14:40:57 krypton systemd[1]: cachix-agent.service: Killing process 3341303 (cachix) with signal SIGKILL.
Jan 09 14:40:57 krypton systemd[1]: cachix-agent.service: Main process exited, code=killed, status=9/KILL
Jan 09 14:40:57 krypton systemd[1]: cachix-agent.service: Failed with result 'timeout'.
Jan 09 14:40:57 krypton systemd[1]: cachix-agent.service: Unit process 3696486 (.cachix-deploym) remains running after unit stopped.
Jan 09 14:40:57 krypton systemd[1]: cachix-agent.service: Unit process 3696586 (perl) remains running after unit stopped.
Jan 09 14:40:57 krypton systemd[1]: cachix-agent.service: Unit process 3696607 (systemctl) remains running after unit stopped.
Jan 09 14:40:57 krypton systemd[1]: Stopped Cachix Deploy Agent.
Jan 09 14:40:57 krypton systemd[1]: cachix-agent.service: Consumed 34min 47.751s CPU time, read 72.5M from disk, written 6.2G to disk, received 27.9M IP traffic, sent 12.1M IP traffic.
Jan 09 14:40:57 krypton su[3696796]: Successful su for tobias by root
Jan 09 14:40:57 krypton su[3696796]: pam_unix(su:session): session opened for user tobias(uid=1000) by (uid=0)
Jan 09 14:40:58 krypton su[3696796]: pam_unix(su:session): session closed for user tobias
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Found left-over process 3696486 (.cachix-deploym) in control group while starting unit. Ignoring.
Jan 09 14:41:00 krypton systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Found left-over process 3696586 (perl) in control group while starting unit. Ignoring.
Jan 09 14:41:00 krypton systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Found left-over process 3697358 (systemctl) in control group while starting unit. Ignoring.
Jan 09 14:41:00 krypton systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Jan 09 14:41:00 krypton systemd[1]: Started Cachix Deploy Agent.
Jan 09 14:41:00 krypton cachix[3697360]: cachix: AgentAlreadyRunning "krypton"
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Main process exited, code=exited, status=1/FAILURE
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Failed with result 'exit-code'.
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Unit process 3696486 (.cachix-deploym) remains running after unit stopped.
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Unit process 3696586 (perl) remains running after unit stopped.
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Unit process 3697358 (systemctl) remains running after unit stopped.
Jan 09 14:41:02 krypton nixos[3696586]: switching to system configuration /nix/store/7rglx2n84867fbqx311igl62kl1xcpi9-nixos-system-krypton-22.11.20230108.8c54d84 failed (status 4)
Jan 09 14:41:02 krypton cachix[3696486]: [2023-01-09 13:41:02][agent.agent][Info][krypton][PID 3696486][ThreadId 4][main:Main cachix-deployment/Main.hs:182:17] Deploying #76 failed.
Jan 09 14:41:05 krypton systemd[1]: cachix-agent.service: Scheduled restart job, restart counter is at 1.
Jan 09 14:41:05 krypton systemd[1]: Stopped Cachix Deploy Agent.
Jan 09 14:41:05 krypton systemd[1]: cachix-agent.service: Consumed 310ms CPU time, read 1.0M from disk, written 40.0K to disk, received 1.4K IP traffic, sent 6.0K IP traffic.
Jan 09 14:41:05 krypton systemd[1]: Started Cachix Deploy Agent.
Jan 09 14:41:05 krypton cachix[3697428]: [2023-01-09 13:41:05][agent.agent][Info][krypton][PID 3697428][ThreadId 9][cachix-1.2-8aLHb8QjGLw7hjnJsWFwRO:Cachix.Deploy.Websocket src/Cachix/Deploy/Websocket.hs:160:17] Krypton 1.2 connecting to cachix.org/ws over HTTPS
Jan 09 14:41:06 krypton cachix[3697428]: [2023-01-09 13:41:06][agent.agent][Info][krypton][PID 3697428][ThreadId 9][cachix-1.2-8aLHb8QjGLw7hjnJsWFwRO:Cachix.Deploy.Websocket src/Cachix/Deploy/Websocket.hs:165:21] Connected to Cachix Deploy service
Jan 09 14:41:06 krypton cachix[3697428]: [2023-01-09 13:41:06][agent.agent][Info][krypton][PID 3697428][ThreadId 4][cachix-1.2-8aLHb8QjGLw7hjnJsWFwRO:Cachix.Deploy.Agent src/Cachix/Deploy/Agent.hs:151:13] Agent registered.
```

Also, `systemctl stop cachix-agent` usually took a while with cachix 1.1, maybe that was part of the problem. With 1.2 there does not seem to be a problem anymore.
