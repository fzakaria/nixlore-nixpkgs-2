From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psst: displays a blank screen on KDE Wayland
Date: Fri, 17 Mar 2023 15:58:18 +0000
Message-ID: <220297.c1474054813@nixpkgs.nixlore.dev>
In-Reply-To: <220297@nixpkgs.nixlore.dev>
References: <220297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220297#issuecomment-1474054813
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on Plasma Wayland.

```
[2023-03-17T15:54:42Z INFO  psst_gui::data::config] loading config: "/home/user/.config/Psst/config.json"
[2023-03-17T15:54:42Z INFO  psst_gui::webapi::local] parsing local tracks: "/home/user/.config/spotify/Users/haiwilliam0-user/local-files.bnk"

(psst-gui:15001): Gtk-CRITICAL **: 12:54:42.484: gtk_widget_set_size_request: assertion 'width >= -1' failed
[2023-03-17T15:54:42Z INFO  psst_core::audio::output::cpal] using audio device: "default"
[2023-03-17T15:54:42Z INFO  psst_core::cache] using cache: "/home/user/.cache/Psst"
[2023-03-17T15:54:42Z INFO  psst_core::audio::output::cpal] opening output stream: StreamConfig { channels: 2, sample_rate: SampleRate(44100), buffer_size: Default }
[2023-03-17T15:54:42Z INFO  psst_core::session::access_token] access token expired, requesting
[2023-03-17T15:54:43Z INFO  psst_gui::data::config] saved config: "/home/user/.config/Psst/config.json"
[2023-03-17T15:54:43Z INFO  psst_gui::data::config] saved config: "/home/user/.config/Psst/config.json"
```
