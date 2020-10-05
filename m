From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd.socket fails after some disconnections.
Date: Mon, 05 Oct 2020 12:38:04 +0000
Message-ID: <99127.c703603914@nixpkgs.nixlore.dev>
In-Reply-To: <99127@nixpkgs.nixlore.dev>
References: <99127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99127#issuecomment-703603914
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Oct 05 06:40:48 t6 systemd[1]: Starting SSH Daemon (120.201.250.44:44340)...
Oct 05 06:40:48 t6 systemd[1]: Started SSH Daemon (120.201.250.44:44340).
Oct 05 06:40:48 t6 sshd[10665]: Connection from 120.201.250.44 port 44340 on 192.168.0.250 port 22 rdomain ""
Oct 05 06:40:48 t6 sshd[10665]: Connection closed by 120.201.250.44 port 44340 [preauth]
Oct 05 06:40:48 t6 systemd[1]: sshd@5774-192.168.0.250:22-120.201.250.44:44340.service: Succeeded.
Oct 05 06:42:11 t6 systemd[1]: Starting SSH Daemon (62.234.182.174:38128)...
Oct 05 06:42:11 t6 systemd[1]: Started SSH Daemon (62.234.182.174:38128).
Oct 05 06:42:11 t6 sshd[10760]: Connection from 62.234.182.174 port 38128 on 192.168.0.250 port 22 rdomain ""
Oct 05 06:42:13 t6 sshd[10760]: Connection closed by 62.234.182.174 port 38128 [preauth]
Oct 05 06:42:13 t6 systemd[1]: sshd@5775-192.168.0.250:22-62.234.182.174:38128.service: Succeeded.
Oct 05 06:43:31 t6 systemd[1]: Starting SSH Daemon (112.85.42.69:47192)...
Oct 05 06:43:31 t6 systemd[1]: Started SSH Daemon (112.85.42.69:47192).
Oct 05 06:43:31 t6 sshd[10848]: Connection from 112.85.42.69 port 47192 on 192.168.0.250 port 22 rdomain ""
Oct 05 06:43:31 t6 sshd[10848]: Unable to negotiate with 112.85.42.69 port 47192: no matching key exchange method found. Their offer: diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1 [preauth]
Oct 05 06:43:31 t6 systemd[1]: sshd@5776-192.168.0.250:22-112.85.42.69:47192.service: Succeeded.
Oct 05 06:47:12 t6 systemd[1]: Starting SSH Daemon (112.85.42.47:60484)...
Oct 05 06:47:12 t6 systemd[1]: Started SSH Daemon (112.85.42.47:60484).
Oct 05 06:47:12 t6 sshd[11034]: Connection from 112.85.42.47 port 60484 on 192.168.0.250 port 22 rdomain ""
Oct 05 06:47:12 t6 sshd[11034]: Unable to negotiate with 112.85.42.47 port 60484: no matching key exchange method found. Their offer: diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1 [preauth]
Oct 05 06:47:12 t6 systemd[1]: sshd@5777-192.168.0.250:22-112.85.42.47:60484.service: Succeeded.
Oct 05 06:51:25 t6 systemd[1]: Starting SSH Daemon (218.92.0.212:52624)...
Oct 05 06:51:25 t6 systemd[1]: Started SSH Daemon (218.92.0.212:52624).
Oct 05 06:51:25 t6 sshd[11243]: Connection from 218.92.0.212 port 52624 on 192.168.0.250 port 22 rdomain ""
Oct 05 06:51:25 t6 sshd[11243]: Unable to negotiate with 218.92.0.212 port 52624: no matching key exchange method found. Their offer: diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1 [preauth]
Oct 05 06:51:25 t6 systemd[1]: sshd@5778-192.168.0.250:22-218.92.0.212:52624.service: Succeeded.
Oct 05 06:52:23 t6 systemd[1]: Starting SSH Daemon (49.233.135.204:41402)...
Oct 05 06:52:23 t6 sshd[11321]: Connection from 49.233.135.204 port 41402 on 192.168.0.250 port 22 rdomain ""
Oct 05 06:52:23 t6 systemd[1]: Started SSH Daemon (49.233.135.204:41402).
Oct 05 06:52:24 t6 sshd[11321]: Connection closed by 49.233.135.204 port 41402 [preauth]
Oct 05 06:52:24 t6 systemd[1]: sshd@5779-192.168.0.250:22-49.233.135.204:41402.service: Succeeded.
Oct 05 06:54:53 t6 systemd[1]: Starting SSH Daemon (112.85.42.69:20556)...
Oct 05 06:54:53 t6 systemd[1]: Started SSH Daemon (112.85.42.69:20556).
Oct 05 06:54:53 t6 sshd[11449]: Connection from 112.85.42.69 port 20556 on 192.168.0.250 port 22 rdomain ""
Oct 05 06:54:53 t6 sshd[11449]: Unable to negotiate with 112.85.42.69 port 20556: no matching key exchange method found. Their offer: diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1 [preauth]
Oct 05 06:54:53 t6 systemd[1]: sshd@5780-192.168.0.250:22-112.85.42.69:20556.service: Succeeded.
Oct 05 07:02:17 t6 systemd[1]: Starting SSH Daemon (218.92.0.248:7611)...
Oct 05 07:02:17 t6 systemd[1]: Started SSH Daemon (218.92.0.248:7611).
Oct 05 07:02:17 t6 sshd[11759]: Connection from 218.92.0.248 port 7611 on 192.168.0.250 port 22 rdomain ""
Oct 05 07:02:17 t6 sshd[11759]: Unable to negotiate with 218.92.0.248 port 7611: no matching key exchange method found. Their offer: diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1 [preauth]
Oct 05 07:02:17 t6 systemd[1]: sshd@5781-192.168.0.250:22-218.92.0.248:7611.service: Succeeded.
Oct 05 07:05:13 t6 systemd[1]: sshd.socket: Failed to queue service startup job (Maybe the service file is missing or not a template unit?): Transport endpoint is not connected
Oct 05 07:05:13 t6 systemd[1]: sshd.socket: Failed with result 'resources'.
Oct 05 07:05:13 t6 systemd[1]: sshd.socket: Consumed 4.031s CPU time, received 86.5M IP traffic, sent 141.1M IP traffic.
```
