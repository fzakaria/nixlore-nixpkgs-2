From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Sat, 18 Nov 2023 16:50:28 +0000
Message-ID: <259405.c1817568047@nixpkgs.nixlore.dev>
In-Reply-To: <259405@nixpkgs.nixlore.dev>
References: <259405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405#issuecomment-1817568047
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vifino error start service:
```
systemd[1]: Started chrony NTP daemon.
chronyd[16748]: chronyd version 4.4 starting (+CMDMON +NTP +REFCLOCK +RTC +PRIVDROP +SCFILTER +SIGND +ASYNCDNS +NTS +SECHASH +IPV6 -DEBUG)
chronyd[16748]: Fatal error : rtcfile directive cannot be used with rtcsync
chronyd[16748]: Fatal error : rtcfile directive cannot be used with rtcsync
systemd[1]: chronyd.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: chronyd.service: Failed with result 'exit-code'.

```
