From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container start fails if tha container was built with flakes
Date: Sun, 07 Mar 2021 23:56:22 +0000
Message-ID: <115257.c792378865@nixpkgs.nixlore.dev>
In-Reply-To: <115257@nixpkgs.nixlore.dev>
References: <115257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115257#issuecomment-792378865
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-- Boot f97f2591adae46af9e6e8eb1ec6a1577 --
mar 07 17:51:37 nixos systemd[1]: Starting Container 'work'...
mar 07 17:51:38 nixos container work[4662]: Spawning container work on /var/lib/containers/work.
mar 07 17:51:38 nixos container work[4662]: Press ^] three times within 1s to kill container.
mar 07 17:51:38 nixos container work[4662]: 
mar 07 17:51:38 nixos container work[4662]: <<< NixOS Stage 2 >>>
mar 07 17:51:38 nixos container work[4662]: 
mar 07 17:51:39 nixos container work[4662]: running activation script...
mar 07 17:51:41 nixos container work[4662]: setting up /etc...
mar 07 17:51:42 nixos container work[4662]: starting systemd...
mar 07 17:51:43 nixos container work[4662]: systemd 247 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP +LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 -ZSTD +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=unified)
mar 07 17:51:43 nixos container work[4662]: Detected virtualization systemd-nspawn.
mar 07 17:51:43 nixos container work[4662]: Detected architecture x86-64.
mar 07 17:51:43 nixos container work[4662]: Failed to create symlink /sys/fs/cgroup/cpuacct: Read-only file system
mar 07 17:51:43 nixos container work[4662]: Failed to create symlink /sys/fs/cgroup/cpu: Read-only file system
mar 07 17:51:43 nixos container work[4662]: Failed to create symlink /sys/fs/cgroup/net_prio: Read-only file system
mar 07 17:51:43 nixos container work[4662]: Failed to create symlink /sys/fs/cgroup/net_cls: Read-only file system
mar 07 17:51:43 nixos container work[4662]: 
mar 07 17:51:43 nixos container work[4662]: Welcome to NixOS 21.05 (Okapi)!
mar 07 17:51:43 nixos container work[4662]: 
mar 07 17:51:43 nixos container work[4662]: Set hostname to <nixos>.
mar 07 17:51:43 nixos container work[4662]: Queued start job for default target Multi-User System.
mar 07 17:51:43 nixos container work[4662]: system-getty.slice: unit configures an IP firewall, but the local system does not support BPF/cgroup firewalling.
mar 07 17:51:43 nixos container work[4662]: (This warning is only shown for the first unit using IP firewalling.)
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Created slice system-getty.slice.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Created slice User and Session Slice.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Started Dispatch Password Requests to Console Directory Watch.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Started Forward Password Requests to Wall Directory Watch.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Local Encrypted Volumes.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Containers.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Paths.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Remote File Systems.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Slices.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Swap.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Listening on Process Core Dump Socket.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Listening on Journal Socket (/dev/log).
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Listening on Journal Socket.
mar 07 17:51:44 nixos container work[4662]:          Mounting Huge Pages File System...
mar 07 17:51:44 nixos container work[4662]:          Starting Journal Service...
mar 07 17:51:44 nixos container work[4662]:          Starting Firewall...
mar 07 17:51:44 nixos container work[4662]:          Starting Apply Kernel Variables...
mar 07 17:51:44 nixos container work[4662]:          Starting Create Static Device Nodes in /dev...
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Started Journal Service.
mar 07 17:51:44 nixos container work[4662]:          Starting Flush Journal to Persistent Storage...
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Mounted Huge Pages File System.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Finished Apply Kernel Variables.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Finished Create Static Device Nodes in /dev.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Local File Systems (Pre).
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Local File Systems.
mar 07 17:51:44 nixos container work[4662]: [FAILED] Failed to start Firewall.
mar 07 17:51:44 nixos container work[4662]: See 'systemctl status firewall.service' for details.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Finished Flush Journal to Persistent Storage.
mar 07 17:51:44 nixos container work[4662]:          Starting Create Volatile Files and Directories...
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Finished Create Volatile Files and Directories.
mar 07 17:51:44 nixos container work[4662]:          Starting Update UTMP about System Boot/Shutdown...
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Finished Update UTMP about System Boot/Shutdown.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target System Initialization.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Started logrotate.timer.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Started Daily Cleanup of Temporary Directories.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Timers.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Listening on D-Bus System Message Bus Socket.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Sockets.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Basic System.
mar 07 17:51:44 nixos container work[4662]:          Starting DHCP Client...
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Started Logrotate Service.
mar 07 17:51:44 nixos container work[4662]:          Starting Name Service Cache Daemon...
mar 07 17:51:44 nixos container work[4662]:          Starting resolvconf update...
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Finished resolvconf update.
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target Network (Pre).
mar 07 17:51:44 nixos container work[4662]: [  OK  ] Reached target All Network Interfaces (deprecated).
mar 07 17:51:44 nixos container work[4662]:          Starting Networking Setup...
mar 07 17:51:45 nixos container work[4662]: [  OK  ] Finished Networking Setup.
mar 07 17:51:45 nixos container work[4662]:          Starting Extra networking commands....
mar 07 17:51:47 nixos container work[4662]: [*     ] (1 of 3) A start job is running for…tworking commands. (3s / no limit)
mar 07 17:51:47 nixos container work[4662]: [51B blob data]
mar 07 17:51:47 nixos container work[4662]: [35B blob data]
mar 07 17:51:47 nixos container work[4662]:          Starting Apache HTTPD...
mar 07 17:51:48 nixos container work[4662]: [  OK  ] Started Name Service Cache Daemon.
mar 07 17:51:48 nixos container work[4662]: [  OK  ] Reached target Host and Network Name Lookups.
mar 07 17:51:48 nixos container work[4662]: [  OK  ] Reached target User and Group Name Lookups.
mar 07 17:51:48 nixos container work[4662]:          Starting User Login Management...
mar 07 17:51:48 nixos container work[4662]:          Starting Permit User Sessions...
mar 07 17:51:48 nixos container work[4662]: [  OK  ] Finished Permit User Sessions.
mar 07 17:51:48 nixos container work[4662]: [  OK  ] Started Console Getty.
mar 07 17:51:48 nixos container work[4662]: [  OK  ] Reached target Login Prompts.
mar 07 17:51:48 nixos container work[4662]: [  OK  ] Started D-Bus System Message Bus.
mar 07 17:51:50 nixos container work[4662]: [  OK  ] Started User Login Management.
mar 07 17:51:51 nixos container work[4662]: [  OK  ] Started Apache HTTPD.
mar 07 17:51:53 nixos systemd[1]: container@work.service: start operation timed out. Terminating.
mar 07 17:51:54 nixos container work[4662]: 
mar 07 17:51:54 nixos container work[4662]: 
mar 07 17:51:54 nixos container work[4662]: <<< Welcome to NixOS 21.05.20210304.c4c5bf8 (x86_64) - console >>>
mar 07 17:51:54 nixos container work[4662]: 
mar 07 17:51:54 nixos container work[4662]: 
mar 07 17:53:23 nixos systemd[1]: container@work.service: State 'stop-sigterm' timed out. Killing.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 4662 (systemd-nspawn) with signal SIGKILL.
mar 07 17:53:23 nixos container work[4662]: nixos login:
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 4670 (systemd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 4900 (systemd-journal) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5349 (dhcpcd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 4943 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5070 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5071 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5072 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5073 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5074 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5050 (systemd-logind) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5054 (agetty) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5060 (dbus-daemon) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5038 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5041 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5042 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5044 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5045 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5046 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5047 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5048 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5076 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5077 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5078 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5079 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5080 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5081 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5082 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5083 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5084 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5085 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5086 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5087 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5088 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5089 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5090 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5091 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5092 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5093 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5094 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5097 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5098 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5099 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5100 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5101 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5103 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5107 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5114 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5115 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5117 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5118 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5119 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5120 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5121 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5133 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5134 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5138 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5139 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5140 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5142 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5143 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5144 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5145 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5146 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5147 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5148 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5149 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5150 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5151 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5152 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5153 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5154 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5155 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5156 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5157 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5158 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5159 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5160 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5161 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5163 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5164 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5166 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5167 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5168 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5169 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5170 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5171 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5172 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5173 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5174 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5175 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5176 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5177 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5178 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5179 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5180 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5181 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5182 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5183 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5184 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5185 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5186 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5187 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5188 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5189 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5190 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5191 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5192 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5193 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5194 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5195 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5196 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5198 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5199 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5200 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5201 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5202 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5203 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5204 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5205 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5206 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5207 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5208 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5209 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5210 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5211 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5212 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5213 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5214 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5215 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5216 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5217 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5218 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5219 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5220 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5221 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5222 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5226 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5227 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5228 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5229 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5230 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5231 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5232 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5233 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5234 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5235 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5236 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5237 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5238 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5239 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5240 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5241 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5242 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5243 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5244 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5245 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5246 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5247 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5248 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5250 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5251 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5252 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5253 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5254 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5255 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5256 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5257 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5258 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5259 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5260 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5261 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5262 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5263 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5264 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5265 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5266 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5270 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5271 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5272 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5273 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos container work[5527]: Spawning container work on /var/lib/containers/work.
mar 07 17:53:23 nixos container work[5527]: Press ^] three times within 1s to kill container.
mar 07 17:53:23 nixos container work[5527]: Failed to register machine: Machine 'work' already exists
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5274 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos container work[5534]: Parent died too early
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5275 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5276 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5277 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5278 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Main process exited, code=killed, status=9/KILL
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 4670 (systemd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5074 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5072 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5073 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5050 (systemd-logind) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5038 (nscd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5079 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5080 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5081 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5082 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5083 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5084 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5133 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5134 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5138 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5142 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5143 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5144 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5145 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5146 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5147 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5148 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5192 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5193 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5194 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5195 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5196 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5198 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5199 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5200 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5203 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5204 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5205 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5206 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5207 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5208 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5209 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5210 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5212 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5221 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5222 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5226 (n/a) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5234 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5238 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5239 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5245 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5246 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5247 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5248 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5250 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5251 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5252 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Killing process 5276 (httpd) with signal SIGKILL.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Failed with result 'timeout'.
mar 07 17:53:23 nixos systemd[1]: Failed to start Container 'work'.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Consumed 1.627s CPU time, no IP traffic.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Scheduled restart job, restart counter is at 1.
mar 07 17:53:23 nixos systemd[1]: Stopped Container 'work'.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Consumed 1.627s CPU time, no IP traffic.
mar 07 17:53:23 nixos systemd[1]: Starting Container 'work'...
mar 07 17:53:23 nixos systemd[1]: container@work.service: Main process exited, code=exited, status=1/FAILURE
mar 07 17:53:23 nixos systemd[1]: container@work.service: Failed with result 'exit-code'.
mar 07 17:53:23 nixos systemd[1]: Failed to start Container 'work'.
mar 07 17:53:23 nixos systemd[1]: container@work.service: Scheduled restart job, restart counter is at 2.
mar 07 17:53:23 nixos systemd[1]: Stopped Container 'work'.
mar 07 17:53:23 nixos systemd[1]: Starting Container 'work'...
mar 07 17:53:23 nixos container work[5550]: Spawning container work on /var/lib/containers/work.
mar 07 17:53:23 nixos container work[5550]: Press ^] three times within 1s to kill container.
mar 07 17:53:23 nixos container work[5550]: Failed to register machine: Machine 'work' already exists
mar 07 17:53:23 nixos systemd[1]: container@work.service: Main process exited, code=exited, status=1/FAILURE
mar 07 17:53:23 nixos systemd[1]: container@work.service: Failed with result 'exit-code'.
mar 07 17:53:23 nixos systemd[1]: Failed to start Container 'work'.
mar 07 17:53:24 nixos systemd[1]: container@work.service: Scheduled restart job, restart counter is at 3.
mar 07 17:53:24 nixos systemd[1]: Stopped Container 'work'.
mar 07 17:53:24 nixos systemd[1]: Starting Container 'work'...
mar 07 17:53:24 nixos container work[5571]: Spawning container work on /var/lib/containers/work.
mar 07 17:53:24 nixos container work[5571]: Press ^] three times within 1s to kill container.
mar 07 17:53:24 nixos container work[5571]: Failed to register machine: Machine 'work' already exists
mar 07 17:53:24 nixos systemd[1]: container@work.service: Main process exited, code=exited, status=1/FAILURE
mar 07 17:53:24 nixos systemd[1]: container@work.service: Failed with result 'exit-code'.
mar 07 17:53:24 nixos systemd[1]: Failed to start Container 'work'.
mar 07 17:53:24 nixos systemd[1]: container@work.service: Scheduled restart job, restart counter is at 4.
mar 07 17:53:24 nixos systemd[1]: Stopped Container 'work'.
mar 07 17:53:24 nixos systemd[1]: Starting Container 'work'...
mar 07 17:53:24 nixos container work[5590]: Spawning container work on /var/lib/containers/work.
mar 07 17:53:24 nixos container work[5590]: Press ^] three times within 1s to kill container.
mar 07 17:53:24 nixos container work[5590]: Failed to register machine: Machine 'work' already exists
mar 07 17:53:24 nixos systemd[1]: container@work.service: Main process exited, code=exited, status=1/FAILURE
mar 07 17:53:24 nixos systemd[1]: container@work.service: Failed with result 'exit-code'.
mar 07 17:53:24 nixos systemd[1]: Failed to start Container 'work'.
mar 07 17:53:24 nixos systemd[1]: container@work.service: Scheduled restart job, restart counter is at 5.
mar 07 17:53:24 nixos systemd[1]: Stopped Container 'work'.
mar 07 17:53:24 nixos systemd[1]: Starting Container 'work'...
mar 07 17:53:24 nixos container work[5609]: Spawning container work on /var/lib/containers/work.
mar 07 17:53:24 nixos container work[5609]: Press ^] three times within 1s to kill container.
mar 07 17:53:24 nixos container work[5609]: Failed to register machine: Machine 'work' already exists
mar 07 17:53:24 nixos systemd[1]: container@work.service: Main process exited, code=exited, status=1/FAILURE
mar 07 17:53:24 nixos systemd[1]: container@work.service: Failed with result 'exit-code'.
mar 07 17:53:24 nixos systemd[1]: Failed to start Container 'work'.
mar 07 17:53:24 nixos systemd[1]: container@work.service: Scheduled restart job, restart counter is at 6.
mar 07 17:53:24 nixos systemd[1]: Stopped Container 'work'.
mar 07 17:53:24 nixos systemd[1]: container@work.service: Start request repeated too quickly.
mar 07 17:53:24 nixos systemd[1]: container@work.service: Failed with result 'exit-code'.
mar 07 17:53:24 nixos systemd[1]: Failed to start Container 'work'.
```
