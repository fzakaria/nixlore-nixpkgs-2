From: "carosy24" <carosy24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Wed, 26 Jul 2023 04:58:48 +0000
Message-ID: <240509.c1650981878@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1650981878
X-GitHub-Login: carosy24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sakib00 here is my config.yaml
I hope this helps.

---
namespace: OWASP
output:
  file_path: ./Fluid-Attacks-Results.csv
  format: CSV
working_dir: .
sast:
  include:
    - /Users/carosy/Downloads/CASA/repo/android/app/build/outputs/apk/debug/app-prod-debug.apk
    - /Users/carosy/Downloads/CASA/repo/android/app/build/outputs/apk/release/app-prod-release.apk
sca:
  include:
    - .
# Note: uncomment this if you want to analyze .apk files.
# apk:
  # include:
    #- /app/app-arm-debug-Android5.apk
    #- /app/app-arm-debug.apk
checks:
- F001
- F004
- F008
- F009
- F010
- F011
.. same
