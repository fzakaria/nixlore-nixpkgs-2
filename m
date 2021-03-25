From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Always restart gitlab.service
Date: Thu, 25 Mar 2021 21:30:37 +0000
Message-ID: <117261.c807527535@nixpkgs.nixlore.dev>
In-Reply-To: <117261@nixpkgs.nixlore.dev>
References: <117261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117261#issuecomment-807527535
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
● gitlab.service
     Loaded: loaded (/nix/store/bg30akiwvn3c400b8v0ynz561ycnz0wh-unit-gitlab.service/gitlab.service; enabled; vendor preset: enabled)
     Active: active (running) since Sat 2021-03-20 14:44:54 UTC; 5 days ago
   Main PID: 12826 (puma)
         IP: 23.1M in, 28.2M out
         IO: 12.7M read, 78.5M written
      Tasks: 58 (limit: 4915)
     Memory: 2.0G
        CPU: 45min 30.250s
     CGroup: /system.slice/gitlab.service
             ├─12826 puma 5.1.1 (unix:///var/gitlab/state//tmp/sockets/gitlab.socket) [gitlab-puma-worker]
             ├─19490 puma: cluster worker 1: 12826 [gitlab-puma-worker]
             ├─19514 puma: cluster worker 0: 12826 [gitlab-puma-worker]
             └─19557 puma: cluster worker 2: 12826 [gitlab-puma-worker]

Mar 25 21:29:40 qaul-services puma[12826]: {"timestamp":"2021-03-25T21:29:40.057Z","pid":12826,"message":"PumaWorkerKiller: Consuming 3166.64453125 mb with master and 3 workers."}
Mar 25 21:29:50 qaul-services puma[19557]: I, [2021-03-25T21:29:50.454063 #19557]  INFO -- : Started POST "/api/v4/jobs/request" for 2a0f:4ac0:0:1::da4 at 2021-03-25 21:29:50 +0000
Mar 25 21:30:00 qaul-services puma[12826]: {"timestamp":"2021-03-25T21:30:00.058Z","pid":12826,"message":"PumaWorkerKiller: Consuming 3166.64453125 mb with master and 3 workers."}
Mar 25 21:30:20 qaul-services puma[19514]: I, [2021-03-25T21:30:20.453288 #19514]  INFO -- : Started POST "/api/v4/jobs/request" for 2a0f:4ac0:0:1::da4 at 2021-03-25 21:30:20 +0000
