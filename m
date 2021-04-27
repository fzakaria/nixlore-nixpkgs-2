From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Tue, 27 Apr 2021 09:37:48 +0000
Message-ID: <118655.c827467398@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-827467398
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore the `hidepid` spam: https://github.com/systemd/systemd/issues/16896#issuecomment-683120176

On the failing sudo: There is some instability in nscd when used with `google-oslogin`, causing `sudo` to fail - see upstream issue https://github.com/GoogleCloudPlatform/guest-oslogin/issues/33. I'm somewhat suspecting google-oslogin itself to be the culprit, but haven't found the time to drill down into this - any help would be appreciated.
