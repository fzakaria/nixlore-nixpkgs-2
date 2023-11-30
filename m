From: "sow-boubacar-jp" <sow-boubacar-jp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Thu, 30 Nov 2023 07:03:32 +0000
Message-ID: <240509.c1833214826@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1833214826
X-GitHub-Login: sow-boubacar-jp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully run the docker.
But I still have one issue when running the scan.
Here is my folder directory

**
scan_artifact
  ├-My-App
  ├--- config.yaml
  ├-Dockerfile
**
Steps:
cd into My-App
Run the following command: 
`docker run --privileged casascan m gitlab:fluidattacks/universe@trunk /skims scan. /Users/username/Desktop/scan_artifact/My-app/config.yaml`
After running the above command i got the following issue
**[ERROR] Enter a valid argument, the argument types are the path to a .yaml configuration file or the path to a directory.**
Any Solutions?
