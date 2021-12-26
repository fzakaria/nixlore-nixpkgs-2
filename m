From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agi: 2.1.0-dev-20210820 -> 2.1.0-dev-20210924
Date: Sun, 26 Dec 2021 08:02:31 +0000
Message-ID: <143262.c1001120906@nixpkgs.nixlore.dev>
In-Reply-To: <143262@nixpkgs.nixlore.dev>
References: <143262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143262#issuecomment-1001120906
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-143262]$ ./results/agi/bin/agi --help
Starting /nix/store/vw0n3crkfb3g9awsg31s7i6ri4m711wx-openjdk-17.0.1+12/bin/java /nix/store/99zqplm2qx7hccdg9c34nkk87amwq76x-agi-2.1.0-dev-20210924/lib/gapic.jar
AGI version 2.1.0:dev-20210924-608d8347fce61a4840f694863a3e6afcc6dc03ca
Usage:
 --help             Print help information. (Default: false)
 --version          Print AGI version. (Default: false)
 --experimental-enable-all
                    Enable all experimental features. Features turned on by this
                    flag are all unstable and under development. (Default:
                    false)
 --experimental-enable-profile-experiments
                    Enable Profile Experiments. (Default: false)
 --experimental-enable-unstable-features
                    Enable various unstable features that are not ready for use
                    yet. (Default: false)
 --gapid            Path to the gapid binaries. (Default: )
 --adb              Path to the adb binary. (Default: )
 --gapis            <host:port> of the gapis server to connect to. (Default: )
 --gapis-auth       The auth token to use when connecting to an exisiting
                    server. (Default: )
 --gapir-args       Additional argument to pass to gapir. (Default: )
 --gapis-args       Additional argument to pass to gapis. (Default: )
 --log-level        Logging level [OFF, ERROR, WARNING, INFO, DEBUG, ALL].
                    (Default: INFO)
 --gapis-log-level  Gapis log level [OFF, ERROR, WARNING, INFO, DEBUG, ALL].
                    (Default: INFO)
 --gapir-log-level  Gapir log level [OFF, ERROR, WARNING, INFO, DEBUG, ALL].
                    (Default: INFO)
 --log-dir          Directory for log files. (Default: /tmp)
 --load-validation-layer
                    Show the option to load the Vulkan validation layer at
                    capture time. (Default: false)

Launcher Flags:
 --jar             Path to the gapic JAR to use
 --vm              Path to the JVM to use
 --vmarg           Extra argument for the JVM (repeatable)
 --console         Run AGI inside a terminal console
 --verbose-startup Log verbosely in the launcher

```
Change looks good to me.
