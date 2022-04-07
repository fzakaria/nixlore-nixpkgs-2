From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pantheon updates 2022-04-07
Date: Thu, 07 Apr 2022 12:18:40 +0000
Message-ID: <167698.c1091665003@nixpkgs.nixlore.dev>
In-Reply-To: <167698@nixpkgs.nixlore.dev>
References: <167698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167698#issuecomment-1091665003
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### [pantheon.gala](https://github.com/elementary/gala): [6.3.0 → 6.3.1](https://github.com/elementary/gala/compare/6.3.0...6.3.1)

Mutter related changes has been reviewed in previous PRs.

- [x] [`WindowSwitcher: Simplify the window indicator by handling directly its content`](https://github.com/elementary/gala/commit/cc83db8fe398feae9f3e4caa8352b65f0c8c96d4)
- [x] [`WindowSwitcher: Follow accent color`](https://github.com/elementary/gala/commit/92d3a735e50d9dfa267dd9ea66c3b193651df857)
- [x] [`WindowSwitcher: Clear indicator background`](https://github.com/elementary/gala/commit/cce53acffecba795b6cc48916d4621a47996d2c9)
- [x] [`Dialogs: add AccessDialog class (#1327)`](https://github.com/elementary/gala/commit/e1f3a151023ac93bfd9f7365ff59943de12c6692)
- [x] [`WindowManager: Rewrite display settings labels (#1329)`](https://github.com/elementary/gala/commit/a1fc426b42e875cae481c222b5bd713ab9055506)
- [x] [`switcher: fix container staying reactive in scene`](https://github.com/elementary/gala/commit/962accdf1a3529a7968b529ad6f35595252ff386)
- [x] [`Always subtract from nat_width the scaled padding over children count (#1336)`](https://github.com/elementary/gala/commit/eb70d6dbba70683b329aeb77d77f20f15d074dd0)
- [x] [`opacity transition on WindowIcons can be null on WM startup`](https://github.com/elementary/gala/commit/8a433d7030def055774f176747913ad629d8813c)
- [x] [`fix segfault if portal could not be acquired`](https://github.com/elementary/gala/commit/33cd59742f16994de79b06a5f4ac68bbf5f0dd8c)
- [x] [`some windows may report null for their titles, catch that case when assigning tooltips`](https://github.com/elementary/gala/commit/26ebdae58a6c42ce9a1cd60d12608ab9a1918389)
- [x] [`fix workspace clone not resizing on monitor geometry changes`](https://github.com/elementary/gala/commit/e43ae576caa5cefd17df8c7a4bf148efa387f2f7)
- [x] [`Add support for Mutter 42`](https://github.com/elementary/gala/commit/7ce741413283e51509878df64149451b54dafbbb)
- [x] [`Update mutter-clutter-9.deps`](https://github.com/elementary/gala/commit/e7d1682cf68e642883d07a4fa5e3c99aaa4046a0)
- [x] [`WindowClone: Remove Granite.CloseButtonPosition`](https://github.com/elementary/gala/commit/1a2109e57199a745d1ad62cb4cb1cd6d0dff8615)
- [x] [`Update bindings to latest Mutter`](https://github.com/elementary/gala/commit/cdcb87afcb4fb5729548a934885ba46b40a601ac)
- [x] [`Update meson.build`](https://github.com/elementary/gala/commit/6dec2707cd3aedf8fccbb34e7b6bd261056b57ea)
- [x] [`Remove redundant test`](https://github.com/elementary/gala/commit/e3a9953607e67ca6ab6947027ad1d682da766891)
- [x] [`Allow super key in multitasking view (#1393)`](https://github.com/elementary/gala/commit/edc3bfd09f44453d8fb6df77f40072c921578d9d)
- [x] [`Fix compile warnings (#1384)`](https://github.com/elementary/gala/commit/7a13e044bb4fb01685d056e664bd75b0464971c2)
- [x] [`Update gala.appdata.xml.in`](https://github.com/elementary/gala/commit/46da45032355f5e9f76c2b67a81991e5f9735308)
- [x] [`Release 6.3.1 (#1398)`](https://github.com/elementary/gala/commit/14fbdf5e04c9c5d9c3676c5cd7cfcc8890950cbe) Tagged: `6.3.1`

### [pantheon.elementary-notifications](https://github.com/elementary/notifications): [6.0.0 → 6.0.1](https://github.com/elementary/notifications/compare/6.0.0...6.0.1)

- [x] [`Revert "Fix #117: Show icons for daemons (#118)" (#122)`](https://github.com/elementary/notifications/commit/8a44793695889bcaa3d50991aa7498535f27d471)
- [x] [`Replace add with attach for Grid (#159)`](https://github.com/elementary/notifications/commit/640977df3f5fe322c3d81591751c1806b7060141)
- [x] [`Replace ButtonBox with Box (#161)`](https://github.com/elementary/notifications/commit/7296f56d167fbdc093d80e2dd5205f7b04cc50a7)
- [x] [`Move dark theme handling to the Application class (#166)`](https://github.com/elementary/notifications/commit/745abd0f643525f2cd7ee247a02fc3e8315e8409)
- [x] [`Improve style in places (#164)`](https://github.com/elementary/notifications/commit/6aab86336a48f3fee854911429f5849b8590cf62)
- [x] [`Application: use startup and dbus_register instead of activate (#168)`](https://github.com/elementary/notifications/commit/035525a58c0422d433688048062f0ec318e3ce94)
- [x] [`Remove old issue templates (#136)`](https://github.com/elementary/notifications/commit/9ec5d232eeb7267c720ad5e171e9250224ae92e7)
- [x] [`Release 6.0.1 (#171)`](https://github.com/elementary/notifications/commit/0377a167753192688bfad017b5e01f444527d41b) Tagged: `6.0.1`

### [pantheon.switchboard-plug-keyboard](https://github.com/elementary/switchboard-plug-keyboard): [2.6.0 → 2.7.0](https://github.com/elementary/switchboard-plug-keyboard/compare/2.6.0...2.7.0)

- [x] [`Adding Multitasking View to Super Key Options (#400)`](https://github.com/elementary/switchboard-plug-keyboard/commit/cf8f18ea56e222c09048bae6a7fe064f0b20260b)
- [x] [`Update io.elementary.switchboard.keyboard.appdata.xml.in`](https://github.com/elementary/switchboard-plug-keyboard/commit/c3ee201b7dfb75c151ee511bc079fb34a5da9451)
- [x] [`Release 2.7.0`](https://github.com/elementary/switchboard-plug-keyboard/commit/12283712b726ad7b3838fc1e5a5760246ebbad30) Tagged: `2.7.0`
