From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub on unstable(3.4.2) can't open Unity Editor 2019.4.39f1
Date: Sun, 25 Jun 2023 17:11:22 +0000
Message-ID: <236381.c1606169179@nixpkgs.nixlore.dev>
In-Reply-To: <236381@nixpkgs.nixlore.dev>
References: <236381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236381#issuecomment-1606169179
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue on `2019.4.31f1`. I installed `2022.3.3f1` to test and it works correctly on that version.

```
{"timestamp":"2023-06-25T17:18:31.427Z","level":"info","moduleName":"LaunchProcess","message":"[ 'Spawning editor instance with command: ', '/home/bddvlpr/.local/share/unity3d/2019.4.31f1/Editor/Unity', ', and arguments: ', [ '-createproject', '/home/bddvlpr/Documents/Unity/REDACTED', '-cloneFromTemplate', '/home/bddvlpr/.local/share/unity3d/2019.4.31f1/Editor/Data/Resources/PackageManager/ProjectTemplates/com.unity.template.3d-4.2.8.tgz', '-cloudOrganization', '', '-cloudEnvironment', 'production', '-useHub', '-hubIPC', '-hubSessionId', 'REDACTED', '-accessToken', 'REDACTED' ] ]"}
{"timestamp":"2023-06-25T17:18:31.435Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Get all entitlement groups' ]"}
{"timestamp":"2023-06-25T17:18:31.438Z","level":"info","moduleName":"LaunchProcess","message":"[ 'child process exited with code 127' ]"}
```

If only the logs were more verbose...
