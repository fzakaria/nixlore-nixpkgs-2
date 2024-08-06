From: "peter-romfeld-bcw" <peter-romfeld-bcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nsncd: 23.05 regression compared to 22.11
Date: Tue, 06 Aug 2024 07:19:38 +0000
Message-ID: <218813.c2270560108@nixpkgs.nixlore.dev>
In-Reply-To: <218813@nixpkgs.nixlore.dev>
References: <218813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218813#issuecomment-2270560108
X-GitHub-Login: peter-romfeld-bcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here are the logs:
```sh
systemd[1]: nscd.service: Main process exited, code=killed, status=11/SEGV
systemd[1]: nscd.service: Failed with result 'signal'.
nscd.service: Consumed 32ms CPU time, received 7.9K IP traffic, sent 1.3K IP traffic.
nscd.service: Scheduled restart job, restart counter is at 3.
Starting Name Service Cache Daemon (nsncd)...
nsncd[213941]: Aug 06 07:16:58.391 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
systemd[1]: Started Name Service Cache Daemon (nsncd).
```
