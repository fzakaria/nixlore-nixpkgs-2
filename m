From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container start fails if tha container was built with flakes
Date: Mon, 08 Mar 2021 18:11:41 +0000
Message-ID: <115257.c792962287@nixpkgs.nixlore.dev>
In-Reply-To: <115257@nixpkgs.nixlore.dev>
References: <115257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115257#issuecomment-792962287
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-- Journal begins at Sat 2021-03-06 15:34:17 CET, ends at Mon 2021-03-08 19:10:25 CET. --
Mar 06 15:34:17 nixos systemd-journald[202]: Journal started
░░ Subject: The journal has been started
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The system journal process has started up, opened the journal
░░ files for writing and is now ready to process requests.
Mar 06 15:34:17 nixos systemd-journald[202]: Runtime Journal (/run/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is 8.0M, max 395.3M, 387.3M free.
░░ Subject: Disk space used by the journal
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ Runtime Journal (/run/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is currently using 8.0M.
░░ Maximum allowed usage is set to 395.3M.
░░ Leaving at least 197.6M free (of currently available 3.8G of disk space).
░░ Enforced usage limit is thus 395.3M, of which 387.3M are still available.
░░ 
░░ The limits controlling how much disk space is used by the journal may
░░ be configured with SystemMaxUse=, SystemKeepFree=, SystemMaxFileSize=,
░░ RuntimeMaxUse=, RuntimeKeepFree=, RuntimeMaxFileSize= settings in
░░ /etc/systemd/journald.conf. See journald.conf(5) for details.
Mar 06 15:34:17 nixos systemd-sysctl[204]: Not setting net/ipv4/conf/all/rp_filter (explicit setting exists).
Mar 06 15:34:17 nixos systemd-sysctl[204]: Not setting net/ipv4/conf/default/rp_filter (explicit setting exists).
Mar 06 15:34:17 nixos systemd-sysctl[204]: Not setting net/ipv4/conf/all/accept_source_route (explicit setting exists).
Mar 06 15:34:17 nixos systemd-sysctl[204]: Not setting net/ipv4/conf/default/accept_source_route (explicit setting exists).
Mar 06 15:34:17 nixos systemd-sysctl[204]: Not setting net/ipv4/conf/all/promote_secondaries (explicit setting exists).
Mar 06 15:34:17 nixos systemd-sysctl[204]: Not setting net/ipv4/conf/default/promote_secondaries (explicit setting exists).
Mar 06 15:34:17 nixos systemd-sysctl[204]: Couldn't write 'fq_codel' to 'net/core/default_qdisc', ignoring: No such file or directory
Mar 06 15:34:17 nixos systemd[1]: Starting Flush Journal to Persistent Storage...
░░ Subject: A start job for unit systemd-journal-flush.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-flush.service has begun execution.
░░ 
░░ The job identifier is 7.
Mar 06 15:34:17 nixos systemd-journald[202]: Time spent on flushing to /var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21 is 1.356ms for 10 entries.
Mar 06 15:34:17 nixos systemd-journald[202]: System Journal (/var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is 8.0M, max 4.0G, 3.9G free.
░░ Subject: Disk space used by the journal
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ System Journal (/var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is currently using 8.0M.
░░ Maximum allowed usage is set to 4.0G.
░░ Leaving at least 4.0G free (of currently available 319.1G of disk space).
░░ Enforced usage limit is thus 4.0G, of which 3.9G are still available.
░░ 
░░ The limits controlling how much disk space is used by the journal may
░░ be configured with SystemMaxUse=, SystemKeepFree=, SystemMaxFileSize=,
░░ RuntimeMaxUse=, RuntimeKeepFree=, RuntimeMaxFileSize= settings in
░░ /etc/systemd/journald.conf. See journald.conf(5) for details.
Mar 06 15:34:18 nixos firewall-start[236]: modprobe: FATAL: Module ip6_tables not found in directory /lib/modules/5.4.99
Mar 06 15:34:17 nixos systemd[1]: firewall.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit firewall.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 3.
Mar 06 15:34:18 nixos firewall-start[235]: ip6tables v1.8.7 (legacy): can't initialize ip6tables table `filter': Table does not exist (do you need to insmod?)
Mar 06 15:34:18 nixos firewall-start[235]: Perhaps ip6tables or your kernel needs to be upgraded.
Mar 06 15:34:17 nixos systemd[1]: firewall.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit firewall.service has entered the 'failed' state with result 'exit-code'.
Mar 06 15:34:17 nixos systemd[1]: Failed to start Firewall.
░░ Subject: A start job for unit firewall.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit firewall.service has finished with a failure.
░░ 
░░ The job identifier is 31 and the job result is failed.
Mar 06 15:34:18 nixos systemd[1]: Finished Flush Journal to Persistent Storage.
░░ Subject: A start job for unit systemd-journal-flush.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-flush.service has finished successfully.
░░ 
░░ The job identifier is 7.
Mar 06 15:34:18 nixos systemd[1]: Starting Create Volatile Files and Directories...
░░ Subject: A start job for unit systemd-tmpfiles-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-setup.service has begun execution.
░░ 
░░ The job identifier is 23.
Mar 06 15:34:18 nixos systemd[1]: Finished Create Volatile Files and Directories.
░░ Subject: A start job for unit systemd-tmpfiles-setup.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-setup.service has finished successfully.
░░ 
░░ The job identifier is 23.
Mar 06 15:34:18 nixos systemd[1]: Starting Rebuild Journal Catalog...
░░ Subject: A start job for unit systemd-journal-catalog-update.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-catalog-update.service has begun execution.
░░ 
░░ The job identifier is 14.
Mar 06 15:34:18 nixos systemd[1]: Starting Update UTMP about System Boot/Shutdown...
░░ Subject: A start job for unit systemd-update-utmp.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-utmp.service has begun execution.
░░ 
░░ The job identifier is 34.
Mar 06 15:34:18 nixos systemd[1]: Finished Update UTMP about System Boot/Shutdown.
░░ Subject: A start job for unit systemd-update-utmp.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-utmp.service has finished successfully.
░░ 
░░ The job identifier is 34.
Mar 06 15:34:18 nixos systemd[1]: Finished Rebuild Journal Catalog.
░░ Subject: A start job for unit systemd-journal-catalog-update.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-catalog-update.service has finished successfully.
░░ 
░░ The job identifier is 14.
Mar 06 15:34:18 nixos systemd[1]: Starting Update is Completed...
░░ Subject: A start job for unit systemd-update-done.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-done.service has begun execution.
░░ 
░░ The job identifier is 36.
Mar 06 15:34:18 nixos systemd[1]: Finished Update is Completed.
░░ Subject: A start job for unit systemd-update-done.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-done.service has finished successfully.
░░ 
░░ The job identifier is 36.
Mar 06 15:34:18 nixos systemd[1]: Reached target System Initialization.
░░ Subject: A start job for unit sysinit.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit sysinit.target has finished successfully.
░░ 
░░ The job identifier is 3.
Mar 06 15:34:18 nixos systemd[1]: Started logrotate.timer.
░░ Subject: A start job for unit logrotate.timer has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit logrotate.timer has finished successfully.
░░ 
░░ The job identifier is 38.
Mar 06 15:34:18 nixos systemd[1]: Started Daily Cleanup of Temporary Directories.
░░ Subject: A start job for unit systemd-tmpfiles-clean.timer has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-clean.timer has finished successfully.
░░ 
░░ The job identifier is 39.
Mar 06 15:34:18 nixos systemd[1]: Reached target Timers.
░░ Subject: A start job for unit timers.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit timers.target has finished successfully.
░░ 
░░ The job identifier is 37.
Mar 06 15:34:18 nixos systemd[1]: Listening on D-Bus System Message Bus Socket.
░░ Subject: A start job for unit dbus.socket has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dbus.socket has finished successfully.
░░ 
░░ The job identifier is 49.
Mar 06 15:34:18 nixos systemd[1]: Condition check resulted in Nix Daemon Socket being skipped.
░░ Subject: A start job for unit nix-daemon.socket has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nix-daemon.socket has finished successfully.
░░ 
░░ The job identifier is 47.
Mar 06 15:34:18 nixos systemd[1]: Reached target Sockets.
░░ Subject: A start job for unit sockets.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit sockets.target has finished successfully.
░░ 
░░ The job identifier is 45.
Mar 06 15:34:18 nixos systemd[1]: Reached target Basic System.
░░ Subject: A start job for unit basic.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit basic.target has finished successfully.
░░ 
░░ The job identifier is 2.
Mar 06 15:34:18 nixos systemd[1]: Condition check resulted in Kernel Auditing being skipped.
░░ Subject: A start job for unit audit.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit audit.service has finished successfully.
░░ 
░░ The job identifier is 44.
Mar 06 15:34:18 nixos systemd[1]: Starting DHCP Client...
░░ Subject: A start job for unit dhcpcd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dhcpcd.service has begun execution.
░░ 
░░ The job identifier is 51.
Mar 06 15:34:18 nixos systemd[1]: Started Logrotate Service.
░░ Subject: A start job for unit logrotate.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit logrotate.service has finished successfully.
░░ 
░░ The job identifier is 56.
Mar 06 15:34:18 nixos systemd[1]: Starting Name Service Cache Daemon...
░░ Subject: A start job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 64.
Mar 06 15:34:18 nixos systemd[1]: Starting resolvconf update...
░░ Subject: A start job for unit resolvconf.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit resolvconf.service has begun execution.
░░ 
░░ The job identifier is 62.
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring file `/etc/passwd` (1)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring file `/etc/group` (3)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring file `/etc/hosts` (4)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring file `/etc/resolv.conf` (5)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring file `/etc/services` (6)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring file `/etc/netgroup` (7)
Mar 06 15:34:18 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos systemd[1]: Started Name Service Cache Daemon.
░░ Subject: A start job for unit nscd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has finished successfully.
░░ 
░░ The job identifier is 64.
Mar 06 15:34:18 nixos systemd[1]: Reached target Host and Network Name Lookups.
░░ Subject: A start job for unit nss-lookup.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nss-lookup.target has finished successfully.
░░ 
░░ The job identifier is 73.
Mar 06 15:34:18 nixos systemd[1]: Reached target User and Group Name Lookups.
░░ Subject: A start job for unit nss-user-lookup.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nss-user-lookup.target has finished successfully.
░░ 
░░ The job identifier is 63.
Mar 06 15:34:18 nixos systemd[1]: Starting User Login Management...
░░ Subject: A start job for unit systemd-logind.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-logind.service has begun execution.
░░ 
░░ The job identifier is 48.
Mar 06 15:34:18 nixos systemd[1]: logrotate.service: Succeeded.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit logrotate.service has successfully entered the 'dead' state.
Mar 06 15:34:18 nixos nscd[247]: 247 monitored file `/etc/resolv.conf` was written to
Mar 06 15:34:18 nixos systemd[1]: Stopping Name Service Cache Daemon...
░░ Subject: A stop job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 74.
Mar 06 15:34:18 nixos systemd[1]: Started D-Bus System Message Bus.
░░ Subject: A start job for unit dbus.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dbus.service has finished successfully.
░░ 
░░ The job identifier is 109.
Mar 06 15:34:18 nixos systemd-logind[259]: New seat seat0.
░░ Subject: A new seat seat0 is now available
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: sd-login(3)
░░ 
░░ A new seat seat0 has been configured and is now available.
Mar 06 15:34:18 nixos systemd[1]: nscd.service: Succeeded.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit nscd.service has successfully entered the 'dead' state.
Mar 06 15:34:18 nixos systemd[1]: Stopped Name Service Cache Daemon.
░░ Subject: A stop job for unit nscd.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit nscd.service has finished.
░░ 
░░ The job identifier is 74 and the job result is done.
Mar 06 15:34:18 nixos systemd[1]: Starting Name Service Cache Daemon...
░░ Subject: A start job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 74.
Mar 06 15:34:18 nixos systemd[1]: Finished resolvconf update.
░░ Subject: A start job for unit resolvconf.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit resolvconf.service has finished successfully.
░░ 
░░ The job identifier is 62.
Mar 06 15:34:18 nixos systemd[1]: Reached target Network (Pre).
░░ Subject: A start job for unit network-pre.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-pre.target has finished successfully.
░░ 
░░ The job identifier is 32.
Mar 06 15:34:18 nixos systemd[1]: Reached target All Network Interfaces (deprecated).
░░ Subject: A start job for unit network-interfaces.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-interfaces.target has finished successfully.
░░ 
░░ The job identifier is 53.
Mar 06 15:34:18 nixos systemd[1]: Starting Networking Setup...
░░ Subject: A start job for unit network-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-setup.service has begun execution.
░░ 
░░ The job identifier is 55.
Mar 06 15:34:18 nixos dbus-daemon[302]: dbus[302]: Unknown username "systemd-timesync" in message bus configuration file
Mar 06 15:34:18 nixos systemd[1]: Started User Login Management.
░░ Subject: A start job for unit systemd-logind.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-logind.service has finished successfully.
░░ 
░░ The job identifier is 48.
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring file `/etc/passwd` (1)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring file `/etc/group` (3)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring file `/etc/hosts` (4)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring file `/etc/resolv.conf` (5)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring file `/etc/services` (6)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring file `/etc/netgroup` (7)
Mar 06 15:34:18 nixos nscd[311]: 311 monitoring directory `/etc` (2)
Mar 06 15:34:18 nixos systemd[1]: Started Name Service Cache Daemon.
░░ Subject: A start job for unit nscd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has finished successfully.
░░ 
░░ The job identifier is 74.
Mar 06 15:34:18 nixos systemd[1]: Finished Networking Setup.
░░ Subject: A start job for unit network-setup.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-setup.service has finished successfully.
░░ 
░░ The job identifier is 55.
Mar 06 15:34:18 nixos systemd[1]: Starting Extra networking commands....
░░ Subject: A start job for unit network-local-commands.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-local-commands.service has begun execution.
░░ 
░░ The job identifier is 54.
Mar 06 15:34:18 nixos systemd[1]: Finished Extra networking commands..
░░ Subject: A start job for unit network-local-commands.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-local-commands.service has finished successfully.
░░ 
░░ The job identifier is 54.
Mar 06 15:34:18 nixos systemd[1]: Reached target Network.
░░ Subject: A start job for unit network.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network.target has finished successfully.
░░ 
░░ The job identifier is 52.
Mar 06 15:34:18 nixos systemd[1]: Starting Apache HTTPD...
░░ Subject: A start job for unit httpd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit httpd.service has begun execution.
░░ 
░░ The job identifier is 72.
Mar 06 15:34:18 nixos systemd[1]: Starting Permit User Sessions...
░░ Subject: A start job for unit systemd-user-sessions.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-user-sessions.service has begun execution.
░░ 
░░ The job identifier is 59.
Mar 06 15:34:18 nixos systemd[1]: Finished Permit User Sessions.
░░ Subject: A start job for unit systemd-user-sessions.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-user-sessions.service has finished successfully.
░░ 
░░ The job identifier is 59.
Mar 06 15:34:18 nixos systemd[1]: Started Console Getty.
░░ Subject: A start job for unit console-getty.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit console-getty.service has finished successfully.
░░ 
░░ The job identifier is 67.
Mar 06 15:34:18 nixos systemd[1]: Condition check resulted in Getty on tty1 being skipped.
░░ Subject: A start job for unit getty@tty1.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit getty@tty1.service has finished successfully.
░░ 
░░ The job identifier is 68.
Mar 06 15:34:18 nixos systemd[1]: Reached target Login Prompts.
░░ Subject: A start job for unit getty.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit getty.target has finished successfully.
░░ 
░░ The job identifier is 66.
Mar 06 15:34:18 nixos systemd[1]: httpd.service: Can't open PID file /run/httpd/httpd.pid (yet?) after start: Operation not permitted
Mar 06 15:34:18 nixos systemd[1]: Started Apache HTTPD.
░░ Subject: A start job for unit httpd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit httpd.service has finished successfully.
░░ 
░░ The job identifier is 72.
Mar 06 15:34:19 nixos dhcpcd[242]: eth0: waiting for carrier
Mar 06 15:34:49 nixos dhcpcd[242]: timed out
Mar 06 15:34:49 nixos dhcpcd[242]: timed out
Mar 06 15:34:49 nixos dhcpcd[242]: forked to background, child pid 573
Mar 06 15:34:49 nixos systemd[1]: Started DHCP Client.
░░ Subject: A start job for unit dhcpcd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dhcpcd.service has finished successfully.
░░ 
░░ The job identifier is 51.
Mar 06 15:34:49 nixos systemd[1]: Reached target Network is Online.
░░ Subject: A start job for unit network-online.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-online.target has finished successfully.
░░ 
░░ The job identifier is 57.
Mar 06 15:34:49 nixos systemd[1]: Reached target Multi-User System.
░░ Subject: A start job for unit multi-user.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit multi-user.target has finished successfully.
░░ 
░░ The job identifier is 1.
Mar 06 15:34:49 nixos systemd[1]: Startup finished in 31.482s.
░░ Subject: User manager start-up is now complete
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The user manager instance for user 0 has been started. All services queued
░░ for starting have been started. Note that other services might still be starting
░░ up or be started at any later time.
░░ 
░░ Startup of the manager took 31482288 microseconds.
-- Boot 82c6a703f57e4b96b9b5afd742e77b6c --
Mar 07 17:51:44 nixos systemd-journald[205]: Journal started
░░ Subject: The journal has been started
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The system journal process has started up, opened the journal
░░ files for writing and is now ready to process requests.
Mar 07 17:51:44 nixos systemd-journald[205]: Runtime Journal (/run/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is 8.0M, max 395.3M, 387.3M free.
░░ Subject: Disk space used by the journal
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ Runtime Journal (/run/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is currently using 8.0M.
░░ Maximum allowed usage is set to 395.3M.
░░ Leaving at least 197.6M free (of currently available 3.8G of disk space).
░░ Enforced usage limit is thus 395.3M, of which 387.3M are still available.
░░ 
░░ The limits controlling how much disk space is used by the journal may
░░ be configured with SystemMaxUse=, SystemKeepFree=, SystemMaxFileSize=,
░░ RuntimeMaxUse=, RuntimeKeepFree=, RuntimeMaxFileSize= settings in
░░ /etc/systemd/journald.conf. See journald.conf(5) for details.
Mar 07 17:51:44 nixos systemd[1]: Starting Flush Journal to Persistent Storage...
░░ Subject: A start job for unit systemd-journal-flush.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-flush.service has begun execution.
░░ 
░░ The job identifier is 34.
Mar 07 17:51:44 nixos systemd[1]: Mounted Huge Pages File System.
░░ Subject: A start job for unit dev-hugepages.mount has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dev-hugepages.mount has finished successfully.
░░ 
░░ The job identifier is 4.
Mar 07 17:51:44 nixos systemd-sysctl[207]: Not setting net/ipv4/conf/all/rp_filter (explicit setting exists).
Mar 07 17:51:44 nixos systemd-sysctl[207]: Not setting net/ipv4/conf/default/rp_filter (explicit setting exists).
Mar 07 17:51:44 nixos systemd-sysctl[207]: Not setting net/ipv4/conf/all/accept_source_route (explicit setting exists).
Mar 07 17:51:44 nixos systemd-sysctl[207]: Not setting net/ipv4/conf/default/accept_source_route (explicit setting exists).
Mar 07 17:51:44 nixos systemd-sysctl[207]: Not setting net/ipv4/conf/all/promote_secondaries (explicit setting exists).
Mar 07 17:51:44 nixos systemd-sysctl[207]: Not setting net/ipv4/conf/default/promote_secondaries (explicit setting exists).
Mar 07 17:51:44 nixos systemd-sysctl[207]: Couldn't write 'fq_codel' to 'net/core/default_qdisc', ignoring: No such file or directory
Mar 07 17:51:44 nixos systemd[1]: Finished Apply Kernel Variables.
░░ Subject: A start job for unit systemd-sysctl.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-sysctl.service has finished successfully.
░░ 
░░ The job identifier is 23.
Mar 07 17:51:44 nixos systemd-journald[205]: Time spent on flushing to /var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21 is 1.556ms for 12 entries.
Mar 07 17:51:44 nixos systemd-journald[205]: System Journal (/var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is 16.0M, max 4.0G, 3.9G free.
░░ Subject: Disk space used by the journal
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ System Journal (/var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is currently using 16.0M.
░░ Maximum allowed usage is set to 4.0G.
░░ Leaving at least 4.0G free (of currently available 357.3G of disk space).
░░ Enforced usage limit is thus 4.0G, of which 3.9G are still available.
░░ 
░░ The limits controlling how much disk space is used by the journal may
░░ be configured with SystemMaxUse=, SystemKeepFree=, SystemMaxFileSize=,
░░ RuntimeMaxUse=, RuntimeKeepFree=, RuntimeMaxFileSize= settings in
░░ /etc/systemd/journald.conf. See journald.conf(5) for details.
Mar 07 17:51:44 nixos firewall-start[240]: modprobe: FATAL: Module ip6_tables not found in directory /lib/modules/5.4.99
Mar 07 17:51:44 nixos systemd[1]: Finished Create Static Device Nodes in /dev.
░░ Subject: A start job for unit systemd-tmpfiles-setup-dev.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-setup-dev.service has finished successfully.
░░ 
░░ The job identifier is 73.
Mar 07 17:51:44 nixos firewall-start[239]: ip6tables v1.8.7 (legacy): can't initialize ip6tables table `filter': Table does not exist (do you need to insmod?)
Mar 07 17:51:44 nixos firewall-start[239]: Perhaps ip6tables or your kernel needs to be upgraded.
Mar 07 17:51:44 nixos systemd[1]: Reached target Local File Systems (Pre).
░░ Subject: A start job for unit local-fs-pre.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit local-fs-pre.target has finished successfully.
░░ 
░░ The job identifier is 13.
Mar 07 17:51:44 nixos systemd[1]: Reached target Local File Systems.
░░ Subject: A start job for unit local-fs.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit local-fs.target has finished successfully.
░░ 
░░ The job identifier is 10.
Mar 07 17:51:44 nixos systemd[1]: Condition check resulted in Rule-based Manager for Device Events and Files being skipped.
░░ Subject: A start job for unit systemd-udevd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-udevd.service has finished successfully.
░░ 
░░ The job identifier is 16.
Mar 07 17:51:44 nixos systemd[1]: firewall.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit firewall.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 3.
Mar 07 17:51:44 nixos systemd[1]: firewall.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit firewall.service has entered the 'failed' state with result 'exit-code'.
Mar 07 17:51:44 nixos systemd[1]: Failed to start Firewall.
░░ Subject: A start job for unit firewall.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit firewall.service has finished with a failure.
░░ 
░░ The job identifier is 14 and the job result is failed.
Mar 07 17:51:44 nixos systemd[1]: Finished Flush Journal to Persistent Storage.
░░ Subject: A start job for unit systemd-journal-flush.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-flush.service has finished successfully.
░░ 
░░ The job identifier is 34.
Mar 07 17:51:44 nixos systemd[1]: Starting Create Volatile Files and Directories...
░░ Subject: A start job for unit systemd-tmpfiles-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-setup.service has begun execution.
░░ 
░░ The job identifier is 36.
Mar 07 17:51:44 nixos systemd[1]: Finished Create Volatile Files and Directories.
░░ Subject: A start job for unit systemd-tmpfiles-setup.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-setup.service has finished successfully.
░░ 
░░ The job identifier is 36.
Mar 07 17:51:44 nixos systemd[1]: Condition check resulted in Rebuild Journal Catalog being skipped.
░░ Subject: A start job for unit systemd-journal-catalog-update.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-catalog-update.service has finished successfully.
░░ 
░░ The job identifier is 28.
Mar 07 17:51:44 nixos systemd[1]: Condition check resulted in Update is Completed being skipped.
░░ Subject: A start job for unit systemd-update-done.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-done.service has finished successfully.
░░ 
░░ The job identifier is 22.
Mar 07 17:51:44 nixos systemd[1]: Starting Update UTMP about System Boot/Shutdown...
░░ Subject: A start job for unit systemd-update-utmp.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-utmp.service has begun execution.
░░ 
░░ The job identifier is 32.
Mar 07 17:51:44 nixos systemd[1]: Finished Update UTMP about System Boot/Shutdown.
░░ Subject: A start job for unit systemd-update-utmp.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-utmp.service has finished successfully.
░░ 
░░ The job identifier is 32.
Mar 07 17:51:44 nixos systemd[1]: Reached target System Initialization.
░░ Subject: A start job for unit sysinit.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit sysinit.target has finished successfully.
░░ 
░░ The job identifier is 3.
Mar 07 17:51:44 nixos systemd[1]: Started logrotate.timer.
░░ Subject: A start job for unit logrotate.timer has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit logrotate.timer has finished successfully.
░░ 
░░ The job identifier is 38.
Mar 07 17:51:44 nixos systemd[1]: Started Daily Cleanup of Temporary Directories.
░░ Subject: A start job for unit systemd-tmpfiles-clean.timer has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-clean.timer has finished successfully.
░░ 
░░ The job identifier is 39.
Mar 07 17:51:44 nixos systemd[1]: Reached target Timers.
░░ Subject: A start job for unit timers.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit timers.target has finished successfully.
░░ 
░░ The job identifier is 37.
Mar 07 17:51:44 nixos systemd[1]: Listening on D-Bus System Message Bus Socket.
░░ Subject: A start job for unit dbus.socket has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dbus.socket has finished successfully.
░░ 
░░ The job identifier is 67.
Mar 07 17:51:44 nixos systemd[1]: Condition check resulted in Nix Daemon Socket being skipped.
░░ Subject: A start job for unit nix-daemon.socket has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nix-daemon.socket has finished successfully.
░░ 
░░ The job identifier is 46.
Mar 07 17:51:44 nixos systemd[1]: Reached target Sockets.
░░ Subject: A start job for unit sockets.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit sockets.target has finished successfully.
░░ 
░░ The job identifier is 45.
Mar 07 17:51:44 nixos systemd[1]: Reached target Basic System.
░░ Subject: A start job for unit basic.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit basic.target has finished successfully.
░░ 
░░ The job identifier is 2.
Mar 07 17:51:44 nixos systemd[1]: Condition check resulted in Kernel Auditing being skipped.
░░ Subject: A start job for unit audit.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit audit.service has finished successfully.
░░ 
░░ The job identifier is 42.
Mar 07 17:51:44 nixos systemd[1]: Starting DHCP Client...
░░ Subject: A start job for unit dhcpcd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dhcpcd.service has begun execution.
░░ 
░░ The job identifier is 51.
Mar 07 17:51:44 nixos systemd[1]: Started Logrotate Service.
░░ Subject: A start job for unit logrotate.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit logrotate.service has finished successfully.
░░ 
░░ The job identifier is 72.
Mar 07 17:51:44 nixos systemd[1]: Starting Name Service Cache Daemon...
░░ Subject: A start job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 49.
Mar 07 17:51:44 nixos systemd[1]: Starting resolvconf update...
░░ Subject: A start job for unit resolvconf.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit resolvconf.service has begun execution.
░░ 
░░ The job identifier is 57.
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring file `/etc/passwd` (1)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring file `/etc/group` (3)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring file `/etc/hosts` (4)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring file `/etc/resolv.conf` (5)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring file `/etc/services` (6)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring file `/etc/netgroup` (7)
Mar 07 17:51:44 nixos nscd[247]: 247 monitoring directory `/etc` (2)
Mar 07 17:51:44 nixos systemd[1]: Finished resolvconf update.
░░ Subject: A start job for unit resolvconf.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit resolvconf.service has finished successfully.
░░ 
░░ The job identifier is 57.
Mar 07 17:51:44 nixos systemd[1]: Reached target Network (Pre).
░░ Subject: A start job for unit network-pre.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-pre.target has finished successfully.
░░ 
░░ The job identifier is 15.
Mar 07 17:51:44 nixos systemd[1]: Reached target All Network Interfaces (deprecated).
░░ Subject: A start job for unit network-interfaces.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-interfaces.target has finished successfully.
░░ 
░░ The job identifier is 53.
Mar 07 17:51:44 nixos systemd[1]: Starting Networking Setup...
░░ Subject: A start job for unit network-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-setup.service has begun execution.
░░ 
░░ The job identifier is 55.
Mar 07 17:51:45 nixos systemd[1]: Finished Networking Setup.
░░ Subject: A start job for unit network-setup.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-setup.service has finished successfully.
░░ 
░░ The job identifier is 55.
Mar 07 17:51:45 nixos systemd[1]: Starting Extra networking commands....
░░ Subject: A start job for unit network-local-commands.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-local-commands.service has begun execution.
░░ 
░░ The job identifier is 54.
Mar 07 17:51:47 nixos systemd[1]: Finished Extra networking commands..
░░ Subject: A start job for unit network-local-commands.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-local-commands.service has finished successfully.
░░ 
░░ The job identifier is 54.
Mar 07 17:51:47 nixos systemd[1]: Reached target Network.
░░ Subject: A start job for unit network.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network.target has finished successfully.
░░ 
░░ The job identifier is 52.
Mar 07 17:51:47 nixos systemd[1]: Starting Apache HTTPD...
░░ Subject: A start job for unit httpd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit httpd.service has begun execution.
░░ 
░░ The job identifier is 69.
Mar 07 17:51:48 nixos systemd[1]: Started Name Service Cache Daemon.
░░ Subject: A start job for unit nscd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has finished successfully.
░░ 
░░ The job identifier is 49.
Mar 07 17:51:48 nixos systemd[1]: Reached target Host and Network Name Lookups.
░░ Subject: A start job for unit nss-lookup.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nss-lookup.target has finished successfully.
░░ 
░░ The job identifier is 48.
Mar 07 17:51:48 nixos systemd[1]: Reached target User and Group Name Lookups.
░░ Subject: A start job for unit nss-user-lookup.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nss-user-lookup.target has finished successfully.
░░ 
░░ The job identifier is 71.
Mar 07 17:51:48 nixos systemd[1]: Starting User Login Management...
░░ Subject: A start job for unit systemd-logind.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-logind.service has begun execution.
░░ 
░░ The job identifier is 66.
Mar 07 17:51:48 nixos systemd[1]: Starting Permit User Sessions...
░░ Subject: A start job for unit systemd-user-sessions.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-user-sessions.service has begun execution.
░░ 
░░ The job identifier is 70.
Mar 07 17:51:48 nixos systemd[1]: Finished Permit User Sessions.
░░ Subject: A start job for unit systemd-user-sessions.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-user-sessions.service has finished successfully.
░░ 
░░ The job identifier is 70.
Mar 07 17:51:48 nixos systemd[1]: Started Console Getty.
░░ Subject: A start job for unit console-getty.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit console-getty.service has finished successfully.
░░ 
░░ The job identifier is 63.
Mar 07 17:51:48 nixos systemd[1]: Condition check resulted in Getty on tty1 being skipped.
░░ Subject: A start job for unit getty@tty1.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit getty@tty1.service has finished successfully.
░░ 
░░ The job identifier is 59.
Mar 07 17:51:48 nixos systemd[1]: Reached target Login Prompts.
░░ Subject: A start job for unit getty.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit getty.target has finished successfully.
░░ 
░░ The job identifier is 58.
Mar 07 17:51:48 nixos systemd[1]: Started D-Bus System Message Bus.
░░ Subject: A start job for unit dbus.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dbus.service has finished successfully.
░░ 
░░ The job identifier is 74.
Mar 07 17:51:48 nixos systemd-logind[344]: New seat seat0.
░░ Subject: A new seat seat0 is now available
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: sd-login(3)
░░ 
░░ A new seat seat0 has been configured and is now available.
Mar 07 17:51:49 nixos dhcpcd[243]: eth0: waiting for carrier
Mar 07 17:51:49 nixos dbus-daemon[349]: dbus[349]: Unknown username "systemd-timesync" in message bus configuration file
Mar 07 17:51:50 nixos systemd[1]: Started User Login Management.
░░ Subject: A start job for unit systemd-logind.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-logind.service has finished successfully.
░░ 
░░ The job identifier is 66.
Mar 07 17:51:50 nixos systemd[1]: logrotate.service: Succeeded.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit logrotate.service has successfully entered the 'dead' state.
Mar 07 17:51:51 nixos systemd[1]: Started Apache HTTPD.
░░ Subject: A start job for unit httpd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit httpd.service has finished successfully.
░░ 
░░ The job identifier is 69.
Mar 07 17:52:19 nixos dhcpcd[243]: timed out
Mar 07 17:52:19 nixos dhcpcd[243]: timed out
Mar 07 17:52:19 nixos dhcpcd[243]: forked to background, child pid 552
Mar 07 17:52:19 nixos systemd[1]: Started DHCP Client.
░░ Subject: A start job for unit dhcpcd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dhcpcd.service has finished successfully.
░░ 
░░ The job identifier is 51.
Mar 07 17:52:19 nixos systemd[1]: Reached target Network is Online.
░░ Subject: A start job for unit network-online.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-online.target has finished successfully.
░░ 
░░ The job identifier is 50.
Mar 07 17:52:19 nixos systemd[1]: Reached target Multi-User System.
░░ Subject: A start job for unit multi-user.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit multi-user.target has finished successfully.
░░ 
░░ The job identifier is 1.
Mar 07 17:52:19 nixos systemd[1]: Startup finished in 36.039s.
░░ Subject: User manager start-up is now complete
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The user manager instance for user 0 has been started. All services queued
░░ for starting have been started. Note that other services might still be starting
░░ up or be started at any later time.
░░ 
░░ Startup of the manager took 36039901 microseconds.
-- Boot 0f19fbaa8534451cb0ad8b766ac15291 --
Mar 08 19:08:37 work systemd-journald[205]: Journal started
░░ Subject: The journal has been started
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The system journal process has started up, opened the journal
░░ files for writing and is now ready to process requests.
Mar 08 19:08:37 work systemd-journald[205]: Runtime Journal (/run/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is 8.0M, max 395.3M, 387.3M free.
░░ Subject: Disk space used by the journal
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ Runtime Journal (/run/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is currently using 8.0M.
░░ Maximum allowed usage is set to 395.3M.
░░ Leaving at least 197.6M free (of currently available 3.8G of disk space).
░░ Enforced usage limit is thus 395.3M, of which 387.3M are still available.
░░ 
░░ The limits controlling how much disk space is used by the journal may
░░ be configured with SystemMaxUse=, SystemKeepFree=, SystemMaxFileSize=,
░░ RuntimeMaxUse=, RuntimeKeepFree=, RuntimeMaxFileSize= settings in
░░ /etc/systemd/journald.conf. See journald.conf(5) for details.
Mar 08 19:08:37 work systemd-sysctl[207]: Not setting net/ipv4/conf/all/rp_filter (explicit setting exists).
Mar 08 19:08:37 work systemd-sysctl[207]: Not setting net/ipv4/conf/default/rp_filter (explicit setting exists).
Mar 08 19:08:37 work systemd-sysctl[207]: Not setting net/ipv4/conf/all/accept_source_route (explicit setting exists).
Mar 08 19:08:37 work systemd-sysctl[207]: Not setting net/ipv4/conf/default/accept_source_route (explicit setting exists).
Mar 08 19:08:37 work systemd-sysctl[207]: Not setting net/ipv4/conf/all/promote_secondaries (explicit setting exists).
Mar 08 19:08:37 work systemd-sysctl[207]: Not setting net/ipv4/conf/default/promote_secondaries (explicit setting exists).
Mar 08 19:08:37 work systemd-sysctl[207]: Couldn't write 'fq_codel' to 'net/core/default_qdisc', ignoring: No such file or directory
Mar 08 19:08:37 work systemd[1]: Starting Flush Journal to Persistent Storage...
░░ Subject: A start job for unit systemd-journal-flush.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-flush.service has begun execution.
░░ 
░░ The job identifier is 29.
Mar 08 19:08:38 work systemd-journald[205]: Time spent on flushing to /var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21 is 1.735ms for 10 entries.
Mar 08 19:08:38 work systemd-journald[205]: System Journal (/var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is 24.0M, max 4.0G, 3.9G free.
░░ Subject: Disk space used by the journal
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ System Journal (/var/log/journal/0c42ae57afa24a9e9200e98ce5c7be21) is currently using 24.0M.
░░ Maximum allowed usage is set to 4.0G.
░░ Leaving at least 4.0G free (of currently available 345.9G of disk space).
░░ Enforced usage limit is thus 4.0G, of which 3.9G are still available.
░░ 
░░ The limits controlling how much disk space is used by the journal may
░░ be configured with SystemMaxUse=, SystemKeepFree=, SystemMaxFileSize=,
░░ RuntimeMaxUse=, RuntimeKeepFree=, RuntimeMaxFileSize= settings in
░░ /etc/systemd/journald.conf. See journald.conf(5) for details.
Mar 08 19:08:38 work systemd[1]: firewall.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit firewall.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 3.
Mar 08 19:08:38 work firewall-start[239]: modprobe: FATAL: Module ip6_tables not found in directory /lib/modules/5.4.99
Mar 08 19:08:38 work systemd[1]: firewall.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit firewall.service has entered the 'failed' state with result 'exit-code'.
Mar 08 19:08:38 work firewall-start[238]: ip6tables v1.8.7 (legacy): can't initialize ip6tables table `filter': Table does not exist (do you need to insmod?)
Mar 08 19:08:38 work firewall-start[238]: Perhaps ip6tables or your kernel needs to be upgraded.
Mar 08 19:08:38 work systemd[1]: Failed to start Firewall.
░░ Subject: A start job for unit firewall.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit firewall.service has finished with a failure.
░░ 
░░ The job identifier is 16 and the job result is failed.
Mar 08 19:08:38 work systemd[1]: Finished Flush Journal to Persistent Storage.
░░ Subject: A start job for unit systemd-journal-flush.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-flush.service has finished successfully.
░░ 
░░ The job identifier is 29.
Mar 08 19:08:38 work systemd[1]: Starting Create Volatile Files and Directories...
░░ Subject: A start job for unit systemd-tmpfiles-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-setup.service has begun execution.
░░ 
░░ The job identifier is 15.
Mar 08 19:08:38 work systemd[1]: Finished Create Volatile Files and Directories.
░░ Subject: A start job for unit systemd-tmpfiles-setup.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-setup.service has finished successfully.
░░ 
░░ The job identifier is 15.
Mar 08 19:08:38 work systemd[1]: Condition check resulted in Rebuild Journal Catalog being skipped.
░░ Subject: A start job for unit systemd-journal-catalog-update.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-journal-catalog-update.service has finished successfully.
░░ 
░░ The job identifier is 34.
Mar 08 19:08:38 work systemd[1]: Condition check resulted in Update is Completed being skipped.
░░ Subject: A start job for unit systemd-update-done.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-done.service has finished successfully.
░░ 
░░ The job identifier is 13.
Mar 08 19:08:38 work systemd[1]: Starting Update UTMP about System Boot/Shutdown...
░░ Subject: A start job for unit systemd-update-utmp.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-utmp.service has begun execution.
░░ 
░░ The job identifier is 22.
Mar 08 19:08:38 work systemd[1]: Finished Update UTMP about System Boot/Shutdown.
░░ Subject: A start job for unit systemd-update-utmp.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-update-utmp.service has finished successfully.
░░ 
░░ The job identifier is 22.
Mar 08 19:08:38 work systemd[1]: Reached target System Initialization.
░░ Subject: A start job for unit sysinit.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit sysinit.target has finished successfully.
░░ 
░░ The job identifier is 3.
Mar 08 19:08:38 work systemd[1]: Started logrotate.timer.
░░ Subject: A start job for unit logrotate.timer has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit logrotate.timer has finished successfully.
░░ 
░░ The job identifier is 41.
Mar 08 19:08:38 work systemd[1]: Started Daily Cleanup of Temporary Directories.
░░ Subject: A start job for unit systemd-tmpfiles-clean.timer has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-tmpfiles-clean.timer has finished successfully.
░░ 
░░ The job identifier is 42.
Mar 08 19:08:38 work systemd[1]: Reached target Timers.
░░ Subject: A start job for unit timers.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit timers.target has finished successfully.
░░ 
░░ The job identifier is 40.
Mar 08 19:08:38 work systemd[1]: Listening on D-Bus System Message Bus Socket.
░░ Subject: A start job for unit dbus.socket has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dbus.socket has finished successfully.
░░ 
░░ The job identifier is 61.
Mar 08 19:08:38 work systemd[1]: Condition check resulted in Nix Daemon Socket being skipped.
░░ Subject: A start job for unit nix-daemon.socket has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nix-daemon.socket has finished successfully.
░░ 
░░ The job identifier is 39.
Mar 08 19:08:38 work systemd[1]: Reached target Sockets.
░░ Subject: A start job for unit sockets.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit sockets.target has finished successfully.
░░ 
░░ The job identifier is 37.
Mar 08 19:08:38 work systemd[1]: Reached target Basic System.
░░ Subject: A start job for unit basic.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit basic.target has finished successfully.
░░ 
░░ The job identifier is 2.
Mar 08 19:08:38 work systemd[1]: Condition check resulted in Kernel Auditing being skipped.
░░ Subject: A start job for unit audit.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit audit.service has finished successfully.
░░ 
░░ The job identifier is 45.
Mar 08 19:08:38 work systemd[1]: Started Logrotate Service.
░░ Subject: A start job for unit logrotate.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit logrotate.service has finished successfully.
░░ 
░░ The job identifier is 64.
Mar 08 19:08:38 work systemd[1]: Starting Name Service Cache Daemon...
░░ Subject: A start job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has begun execution.
░░ 
░░ The job identifier is 57.
Mar 08 19:08:38 work systemd[1]: Starting resolvconf update...
░░ Subject: A start job for unit resolvconf.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit resolvconf.service has begun execution.
░░ 
░░ The job identifier is 71.
Mar 08 19:08:38 work nscd[246]: 246 monitoring file `/etc/passwd` (1)
Mar 08 19:08:38 work nscd[246]: 246 monitoring directory `/etc` (2)
Mar 08 19:08:38 work nscd[246]: 246 monitoring file `/etc/group` (3)
Mar 08 19:08:38 work nscd[246]: 246 monitoring directory `/etc` (2)
Mar 08 19:08:38 work nscd[246]: 246 monitoring file `/etc/hosts` (4)
Mar 08 19:08:38 work nscd[246]: 246 monitoring directory `/etc` (2)
Mar 08 19:08:38 work nscd[246]: 246 monitoring file `/etc/resolv.conf` (5)
Mar 08 19:08:38 work nscd[246]: 246 monitoring directory `/etc` (2)
Mar 08 19:08:38 work nscd[246]: 246 monitoring file `/etc/services` (6)
Mar 08 19:08:38 work nscd[246]: 246 monitoring directory `/etc` (2)
Mar 08 19:08:38 work nscd[246]: 246 monitoring file `/etc/netgroup` (7)
Mar 08 19:08:38 work nscd[246]: 246 monitoring directory `/etc` (2)
Mar 08 19:08:38 work systemd[1]: Finished resolvconf update.
░░ Subject: A start job for unit resolvconf.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit resolvconf.service has finished successfully.
░░ 
░░ The job identifier is 71.
Mar 08 19:08:38 work systemd[1]: Reached target Network (Pre).
░░ Subject: A start job for unit network-pre.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-pre.target has finished successfully.
░░ 
░░ The job identifier is 17.
Mar 08 19:08:38 work systemd[1]: Reached target All Network Interfaces (deprecated).
░░ Subject: A start job for unit network-interfaces.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-interfaces.target has finished successfully.
░░ 
░░ The job identifier is 68.
Mar 08 19:08:38 work systemd[1]: Starting Networking Setup...
░░ Subject: A start job for unit network-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-setup.service has begun execution.
░░ 
░░ The job identifier is 65.
Mar 08 19:08:38 work systemd[1]: Finished Networking Setup.
░░ Subject: A start job for unit network-setup.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-setup.service has finished successfully.
░░ 
░░ The job identifier is 65.
Mar 08 19:08:38 work systemd[1]: Starting Extra networking commands....
░░ Subject: A start job for unit network-local-commands.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-local-commands.service has begun execution.
░░ 
░░ The job identifier is 67.
Mar 08 19:08:38 work systemd[1]: Finished Extra networking commands..
░░ Subject: A start job for unit network-local-commands.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-local-commands.service has finished successfully.
░░ 
░░ The job identifier is 67.
Mar 08 19:08:38 work systemd[1]: Reached target Network.
░░ Subject: A start job for unit network.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network.target has finished successfully.
░░ 
░░ The job identifier is 66.
Mar 08 19:08:38 work systemd[1]: Reached target Network is Online.
░░ Subject: A start job for unit network-online.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-online.target has finished successfully.
░░ 
░░ The job identifier is 58.
Mar 08 19:08:38 work systemd[1]: Starting Apache HTTPD...
░░ Subject: A start job for unit httpd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit httpd.service has begun execution.
░░ 
░░ The job identifier is 48.
Mar 08 19:08:38 work systemd[1]: Started Name Service Cache Daemon.
░░ Subject: A start job for unit nscd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nscd.service has finished successfully.
░░ 
░░ The job identifier is 57.
Mar 08 19:08:38 work systemd[1]: Reached target Host and Network Name Lookups.
░░ Subject: A start job for unit nss-lookup.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nss-lookup.target has finished successfully.
░░ 
░░ The job identifier is 63.
Mar 08 19:08:38 work systemd[1]: Reached target User and Group Name Lookups.
░░ Subject: A start job for unit nss-user-lookup.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nss-user-lookup.target has finished successfully.
░░ 
░░ The job identifier is 56.
Mar 08 19:08:38 work systemd[1]: Starting User Login Management...
░░ Subject: A start job for unit systemd-logind.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-logind.service has begun execution.
░░ 
░░ The job identifier is 60.
Mar 08 19:08:38 work systemd[1]: Starting Permit User Sessions...
░░ Subject: A start job for unit systemd-user-sessions.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-user-sessions.service has begun execution.
░░ 
░░ The job identifier is 72.
Mar 08 19:08:38 work systemd[1]: Finished Permit User Sessions.
░░ Subject: A start job for unit systemd-user-sessions.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-user-sessions.service has finished successfully.
░░ 
░░ The job identifier is 72.
Mar 08 19:08:38 work systemd[1]: Started Console Getty.
░░ Subject: A start job for unit console-getty.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit console-getty.service has finished successfully.
░░ 
░░ The job identifier is 55.
Mar 08 19:08:39 work systemd[1]: Condition check resulted in Getty on tty1 being skipped.
░░ Subject: A start job for unit getty@tty1.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit getty@tty1.service has finished successfully.
░░ 
░░ The job identifier is 51.
Mar 08 19:08:39 work systemd[1]: Reached target Login Prompts.
░░ Subject: A start job for unit getty.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit getty.target has finished successfully.
░░ 
░░ The job identifier is 50.
Mar 08 19:08:39 work systemd[1]: Started D-Bus System Message Bus.
░░ Subject: A start job for unit dbus.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit dbus.service has finished successfully.
░░ 
░░ The job identifier is 74.
Mar 08 19:08:39 work systemd-logind[343]: New seat seat0.
░░ Subject: A new seat seat0 is now available
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: sd-login(3)
░░ 
░░ A new seat seat0 has been configured and is now available.
Mar 08 19:08:39 work dbus-daemon[348]: dbus[348]: Unknown username "systemd-timesync" in message bus configuration file
Mar 08 19:08:39 work systemd[1]: Started User Login Management.
░░ Subject: A start job for unit systemd-logind.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-logind.service has finished successfully.
░░ 
░░ The job identifier is 60.
Mar 08 19:08:39 work systemd[1]: Started Apache HTTPD.
░░ Subject: A start job for unit httpd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit httpd.service has finished successfully.
░░ 
░░ The job identifier is 48.
Mar 08 19:08:39 work systemd[1]: Reached target Multi-User System.
░░ Subject: A start job for unit multi-user.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit multi-user.target has finished successfully.
░░ 
░░ The job identifier is 1.
Mar 08 19:08:39 work systemd[1]: Startup finished in 2.109s.
░░ Subject: User manager start-up is now complete
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The user manager instance for user 0 has been started. All services queued
░░ for starting have been started. Note that other services might still be starting
░░ up or be started at any later time.
░░ 
░░ Startup of the manager took 2109149 microseconds.
Mar 08 19:08:39 work systemd[1]: logrotate.service: Succeeded.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit logrotate.service has successfully entered the 'dead' state.
Mar 08 19:09:10 work su[547]: Successful su for root by root
Mar 08 19:09:10 work su[547]: pam_unix(su:session): session opened for user root(uid=0) by (uid=0)
Mar 08 19:09:59 work su[547]: pam_unix(su:session): session closed for user root
Mar 08 19:10:25 work su[556]: Successful su for root by root
Mar 08 19:10:25 work su[556]: pam_unix(su:session): session opened for user root(uid=0) by (uid=0)
```
