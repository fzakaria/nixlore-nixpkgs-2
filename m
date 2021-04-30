From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 07:26:44 +0000
Message-ID: <121226.c829899888@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-829899888
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `phosh` in `services.xserver.displayManager.sessionPackages`, I can log in to phosh through GDM. So we should probably add that plus `services.xserver.desktopManager.gnome3.enable = true;` and probably create a NixOS module for feedbackd and enable that here as I am getting ton of errors like:

```
Apr 30 07:25:10 nixos .phosh-wrapped[1231]: Failed to trigger feedback for 'window-close': GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.sigxcpu.Feedback was not provided by any .service files
```
