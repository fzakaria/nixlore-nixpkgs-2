From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifi: 1.16.0 -> 1.16.1
Date: Sun, 01 May 2022 17:16:29 +0000
Message-ID: <171015.c1114289920@nixpkgs.nixlore.dev>
In-Reply-To: <171015@nixpkgs.nixlore.dev>
References: <171015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171015#issuecomment-1114289920
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working:
```
...
nifi # [   12.713953] nifi.sh[939]: Java home: /nix/store/x1sp662y4jjsiz50856slc2gbxnm7mhh-openjdk-8u322-ga-jre
nifi # [   12.715577] nifi.sh[939]: NiFi home: /var/lib/nifi
nifi # [   12.717138] nifi.sh[939]: Bootstrap Config File: /var/lib/nifi/conf/bootstrap.conf
nifi # [   15.735832] systemd[1]: nifi.service: Can't open PID file /run/nifi/nifi.pid (yet?) after start: Operation not permitted
nifi # [   17.402618] systemd[1]: nifi.service: Supervising process 988 which is not our child. We'll most likely not notice when it exits.
nifi # [   17.407578] systemd[1]: Started Apache NiFi.
nifi # [   17.408470] systemd[1]: Reached target Multi-User System.
nifi # [   17.409801] systemd[1]: Startup finished in 4.987s (kernel) + 12.421s (userspace) = 17.409s.
(finished: waiting for unit nifi.service, in 18.42 seconds)
nifi: waiting for TCP port 8080
nifi # Connection to localhost (127.0.0.1) 8080 port [tcp/http-alt] succeeded!
(finished: waiting for TCP port 8080, in 126.46 seconds)
nifi: must succeed: curl --fail http://127.0.0.1:8080/nifi/login 2> /dev/null | grep 'NiFi Login'
(finished: must succeed: curl --fail http://127.0.0.1:8080/nifi/login 2> /dev/null | grep 'NiFi Login', in 1.60 seconds)
nifi: waiting for the VM to power off
...
```
