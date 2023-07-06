From: "carosy24" <carosy24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Thu, 06 Jul 2023 06:17:23 +0000
Message-ID: <240509.c1623057411@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1623057411
X-GitHub-Login: carosy24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ganesh1593 

namespace: OWASP
output:
  file_path: ./Fluid-Attacks-Results.csv
  format: CSV
working_dir: .
sast:
  include:
    - .
    - .
# Note: uncomment this if you want to analyze .apk files.
apk:
  include:
    - /Users/carosy/dd/master/android/app/build/outputs/apk/debug/debug.apk
    - /Users/carosy/dd/master/android/app/build/outputs/apk/release/release.apk
checks:

-------
Thanks for the answer!
I'm getting the same error when I do what you wrote above, but I don't know what to do.
