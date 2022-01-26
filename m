From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Wed, 26 Jan 2022 23:01:04 +0000
Message-ID: <91218.c1022680636@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1022680636
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
; chromium  --enable-usermedia-screen-capturing                         
def-matcher: command not found
Gtk-Message: 23:57:24.474: Failed to load module "appmenu-gtk-module"
libva error: vaGetDriverNameByIndex() failed with unknown libva error, driver_name = (null)
[71459:71459:0126/235724.561483:ERROR:sandbox_linux.cc(378)] InitializeSandbox() called with multiple threads in process gpu-process.
[71425:71453:0126/235725.919188:ERROR:ev_root_ca_metadata.cc(841)] Failed to register OID: 0
[71425:71425:0126/235726.178463:ERROR:interface_endpoint_client.cc(658)] Message 1 rejected by interface blink.mojom.WidgetHost
[71425:71472:0126/235728.933338:ERROR:chrome_browser_main_extra_parts_metrics.cc(227)] START: ReportBluetoothAvailability(). If you don't see the END: message, this is crbug.com/1216328.
[71425:71472:0126/235728.933366:ERROR:chrome_browser_main_extra_parts_metrics.cc(230)] END: ReportBluetoothAvailability()
[71459:71459:0126/235731.229999:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
```

In the `journal --user -u xdg-desktop-portal` there was only  `gen 26 21:20:29 nixos .xdg-desktop-po[8517]: Caught PipeWire error: connection error`
