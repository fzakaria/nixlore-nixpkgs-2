From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluffychat: flutter-based Matrix client
Date: Wed, 14 Jul 2021 03:48:43 +0000
Message-ID: <101111.c879563368@nixpkgs.nixlore.dev>
In-Reply-To: <101111@nixpkgs.nixlore.dev>
References: <101111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101111#issuecomment-879563368
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flutter seems spooky:

                    Welcome to Flutter! - https://flutter.dev

    The Flutter tool uses Google Analytics to anonymously report feature usage
    statistics and basic crash reports. This data is used to help improve
    Flutter tools over time.

    Flutter tool analytics are not sent on the very first run. To disable
    reporting, type 'flutter config --no-analytics'. To display the current
    setting, type 'flutter config'. If you opt out of analytics, an opt-out
    event will be sent, and then no further information will be sent by the
    Flutter tool.

    By downloading the Flutter SDK, you agree to the Google Terms of Service.
    Note: The Google Privacy Policy describes how data is handled in this
    service.

    Moreover, Flutter includes the Dart SDK, which may send usage metrics and
    crash reports to Google.

    Read about data we send with crash reports:
    https://flutter.dev/docs/reference/crash-reporting

    See Google's privacy policy:
    https://policies.google.com/privacy

I think we'll need to see how other distros cleanse of telemetry.  Also Flutter seems to be downloading dependencies by itself which is AFAICT against the Nix-way.
