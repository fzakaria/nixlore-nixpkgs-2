From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadd-notification-center: 1.7.2 -> 1.7.3
Date: Mon, 15 Feb 2021 11:30:32 +0000
Message-ID: <109901.c779160962@nixpkgs.nixlore.dev>
In-Reply-To: <109901@nixpkgs.nixlore.dev>
References: <109901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109901#issuecomment-779160962
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feel free to ignore the following question: how do you run the service ? I've tried adding 
```
    dbus.packages = [
      pkgs.deadd-notification-center
    ];
```
but dbus-monitor returns 
```
   string "Could not get owner of name 'org.freedesktop.Notifications': no such name"
method call time=1613388383.898110 sender=:1.73 -> destination=org.freedesktop.Notifications serial=6 path=/org/freedesktop/Notifications; interface=org.freedesktop.Notifications; member=GetServerInformation
error time=1613388383.898117 sender=org.freedesktop.DBus -> destination=:1.73 error_name=org.freedesktop.DBus.Error.ServiceUnknown reply_serial=6
   string "The name org.freedesktop.Notifications was not provided by any .service files"
```
 after a notify-send.
