From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad 2021.1 cannot connect to server
Date: Thu, 18 Feb 2021 12:52:58 +0000
Message-ID: <113589.c781322716@nixpkgs.nixlore.dev>
In-Reply-To: <113589@nixpkgs.nixlore.dev>
References: <113589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113589#issuecomment-781322716
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mullvad-daemon log
```
[2021-02-18 13:45:43.956][mullvad_daemon::version][INFO] Starting mullvad-daemon - 2021.1 2021-02-10
[2021-02-18 13:45:43.957][mullvad_daemon][INFO] Logging to /var/log/mullvad-vpn
[2021-02-18 13:45:43.957][mullvad_daemon][INFO] Management interface listening on /var/run/mullvad-vpn
[2021-02-18 13:45:44.015][mullvad_daemon::relays][INFO] Initialized with 764 cached relays from 2021-02-18 13:08:45.363
[2021-02-18 13:45:44.015][mullvad_daemon::settings][INFO] Loading settings from /etc/mullvad-vpn/settings.json
[2021-02-18 13:45:44.015][mullvad_daemon::account_history][INFO] Opening account history file in /etc/mullvad-vpn/account-history.json
[2021-02-18 13:45:44.033][talpid_core::firewall][INFO] Resetting firewall policy
[2021-02-18 13:45:44.033][mullvad_daemon][INFO] Account already has wireguard key, starting key rotation.
[2021-02-18 13:45:44.315][mullvad_daemon::relays][INFO] Downloaded relay inventory has 764 relays
[2021-02-18 13:45:54.475][mullvad_daemon::relays][INFO] Selected relay de9-wireguard at 185.209.196.68
[2021-02-18 13:45:54.476][talpid_core::firewall][INFO] Applying firewall policy: Connecting to 185.209.196.68:31328 over UDP with gateways 10.64.0.1,fc00:bbbb:bbbb:bb01::1, Allowing LAN
[2021-02-18 13:46:09.560][talpid_core::tunnel::wireguard][WARN] Timeout while checking tunnel connection
[2021-02-18 13:46:09.636][talpid_core::tunnel_state_machine::connecting_state][INFO] Tunnel closed. Reconnecting, attempt 1.
[2021-02-18 13:46:09.637][talpid_core::routing::imp::imp][ERROR] Failed to remove route - ::/0 via dev wg-mullvad table 1836018789 - Netlink error
[2021-02-18 13:46:09.637][mullvad_daemon::relays][INFO] Selected relay de17-wireguard at 193.27.14.146
[2021-02-18 13:46:09.637][talpid_core::firewall][INFO] Applying firewall policy: Connecting to 193.27.14.146:53 over UDP with gateways 10.64.0.1,fc00:bbbb:bbbb:bb01::1, Allowing LAN
```
