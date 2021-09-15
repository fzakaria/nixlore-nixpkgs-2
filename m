From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PowerShell doesn't build
Date: Wed, 15 Sep 2021 22:54:00 +0000
Message-ID: <138008.c920445574@nixpkgs.nixlore.dev>
In-Reply-To: <138008@nixpkgs.nixlore.dev>
References: <138008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138008#issuecomment-920445574
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

powershell failed to build for me too.

  nix-rebuild switch
````shell
building '/nix/store/84yx0bkxjx5l736vzgngcmbwhgls201a-powershell-7.1.4.drv'...
./32/libEGL_nvidia.so.470.63.01
./32/libGLESv2.so.2.1.0
./32/libGLESv1_CM_nvidia.so.470.63.01
./32/libOpenCL.so.1.0.0
./32/libnvidia-fbc.so.470.63.01
./32/libGLdispatch.so.0
./32/libGLESv1_CM.so.1.2.0
./32/libGLESv2_nvidia.so.470.63.01
./32/libEGL.so.1.1.0
./32/libnvidia-opticalflow.so.470.63.01
./32/libnvidia-eglcore.so.470.63.01
unpacking sources
unpacking source archive /nix/store/xp4ha0wdfhwmgx7hva9626amlhcz1dql-source
./32/libvdpau_nvidia.so.470.63.01
./32/libnvidia-glsi.so.470.63.01
./32/libnvidia-tls.so.470.63.01
./32/libnvidia-glcore.so.470.63.01
source root is source
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
LICENSE.txt
Markdig.Signed.dll
Microsoft.ApplicationInsights.dll
Microsoft.CSharp.dll
Microsoft.CodeAnalysis.CSharp.dll
Microsoft.CodeAnalysis.dll
Microsoft.Management.Infrastructure.dll
Microsoft.PowerShell.Commands.Management.dll
Microsoft.PowerShell.Commands.Management.pdb
Microsoft.PowerShell.Commands.Management.xml
Microsoft.PowerShell.Commands.Utility.dll
Microsoft.PowerShell.Commands.Utility.pdb
Microsoft.PowerShell.Commands.Utility.xml
Microsoft.PowerShell.ConsoleHost.dll
Microsoft.PowerShell.ConsoleHost.pdb
Microsoft.PowerShell.ConsoleHost.xml
Microsoft.PowerShell.MarkdownRender.dll
Microsoft.PowerShell.MarkdownRender.pdb
Microsoft.PowerShell.MarkdownRender.xml
Microsoft.PowerShell.SDK.dll
Microsoft.PowerShell.SDK.pdb
Microsoft.PowerShell.SDK.xml
Microsoft.PowerShell.Security.dll
Microsoft.PowerShell.Security.pdb
Microsoft.PowerShell.Security.xml
Microsoft.VisualBasic.Core.dll
Microsoft.VisualBasic.dll
Microsoft.Win32.Primitives.dll
Microsoft.Win32.Registry.AccessControl.dll
Microsoft.Win32.Registry.dll
Microsoft.Win32.SystemEvents.dll
Modules
NJsonSchema.dll
Namotion.Reflection.dll
Newtonsoft.Json.dll
Schemas
System.AppContext.dll
System.Buffers.dll
System.CodeDom.dll
System.Collections.Concurrent.dll
System.Collections.Immutable.dll
System.Collections.NonGeneric.dll
System.Collections.Specialized.dll
System.Collections.dll
System.ComponentModel.Annotations.dll
System.ComponentModel.Composition.Registration.dll
System.ComponentModel.Composition.dll
System.ComponentModel.DataAnnotations.dll
System.ComponentModel.EventBasedAsync.dll
System.ComponentModel.Primitives.dll
System.ComponentModel.TypeConverter.dll
System.ComponentModel.dll
System.Configuration.ConfigurationManager.dll
System.Configuration.dll
System.Console.dll
System.Core.dll
System.Data.Common.dll
System.Data.DataSetExtensions.dll
System.Data.Odbc.dll
System.Data.OleDb.dll
System.Data.SqlClient.dll
System.Data.dll
System.Diagnostics.Contracts.dll
System.Diagnostics.Debug.dll
System.Diagnostics.DiagnosticSource.dll
System.Diagnostics.EventLog.dll
System.Diagnostics.FileVersionInfo.dll
System.Diagnostics.PerformanceCounter.dll
System.Diagnostics.Process.dll
System.Diagnostics.StackTrace.dll
System.Diagnostics.TextWriterTraceListener.dll
System.Diagnostics.Tools.dll
System.Diagnostics.TraceSource.dll
System.Diagnostics.Tracing.dll
System.DirectoryServices.AccountManagement.dll
System.DirectoryServices.Protocols.dll
System.DirectoryServices.dll
System.Drawing.Common.dll
System.Drawing.Primitives.dll
System.Drawing.dll
System.Dynamic.Runtime.dll
System.Formats.Asn1.dll
System.Globalization.Calendars.dll
System.Globalization.Extensions.dll
System.Globalization.dll
System.IO.Compression.Brotli.dll
System.IO.Compression.FileSystem.dll
System.IO.Compression.ZipFile.dll
System.IO.Compression.dll
System.IO.FileSystem.AccessControl.dll
System.IO.FileSystem.DriveInfo.dll
System.IO.FileSystem.Primitives.dll
System.IO.FileSystem.Watcher.dll
System.IO.FileSystem.dll
System.IO.IsolatedStorage.dll
System.IO.MemoryMappedFiles.dll
System.IO.Packaging.dll
System.IO.Pipes.AccessControl.dll
System.IO.Pipes.dll
System.IO.Ports.dll
System.IO.UnmanagedMemoryStream.dll
System.IO.dll
System.Linq.Expressions.dll
System.Linq.Parallel.dll
System.Linq.Queryable.dll
System.Linq.dll
System.Management.Automation.dll
System.Management.Automation.pdb
System.Management.Automation.xml
System.Management.dll
System.Memory.dll
System.Net.Http.Json.dll
System.Net.Http.WinHttpHandler.dll
System.Net.Http.dll
System.Net.HttpListener.dll
System.Net.Mail.dll
System.Net.NameResolution.dll
System.Net.NetworkInformation.dll
System.Net.Ping.dll
System.Net.Primitives.dll
System.Net.Requests.dll
System.Net.Security.dll
System.Net.ServicePoint.dll
System.Net.Sockets.dll
System.Net.WebClient.dll
System.Net.WebHeaderCollection.dll
System.Net.WebProxy.dll
System.Net.WebSockets.Client.dll
System.Net.WebSockets.dll
System.Net.dll
System.Numerics.Vectors.dll
System.Numerics.dll
System.ObjectModel.dll
System.Private.CoreLib.dll
System.Private.DataContractSerialization.dll
System.Private.ServiceModel.dll
System.Private.Uri.dll
System.Private.Xml.Linq.dll
System.Private.Xml.dll
System.Reflection.Context.dll
System.Reflection.DispatchProxy.dll
System.Reflection.Emit.ILGeneration.dll
System.Reflection.Emit.Lightweight.dll
System.Reflection.Emit.dll
System.Reflection.Extensions.dll
System.Reflection.Metadata.dll
System.Reflection.Primitives.dll
System.Reflection.TypeExtensions.dll
System.Reflection.dll
System.Resources.Reader.dll
System.Resources.ResourceManager.dll
System.Resources.Writer.dll
System.Runtime.Caching.dll
System.Runtime.CompilerServices.Unsafe.dll
System.Runtime.CompilerServices.VisualC.dll
System.Runtime.Extensions.dll
System.Runtime.Handles.dll
System.Runtime.InteropServices.RuntimeInformation.dll
System.Runtime.InteropServices.dll
System.Runtime.Intrinsics.dll
System.Runtime.Loader.dll
System.Runtime.Numerics.dll
System.Runtime.Serialization.Formatters.dll
System.Runtime.Serialization.Json.dll
System.Runtime.Serialization.Primitives.dll
System.Runtime.Serialization.Xml.dll
System.Runtime.Serialization.dll
System.Runtime.dll
System.Security.AccessControl.dll
System.Security.Claims.dll
System.Security.Cryptography.Algorithms.dll
System.Security.Cryptography.Cng.dll
System.Security.Cryptography.Csp.dll
System.Security.Cryptography.Encoding.dll
System.Security.Cryptography.OpenSsl.dll
System.Security.Cryptography.Pkcs.dll
System.Security.Cryptography.Primitives.dll
System.Security.Cryptography.ProtectedData.dll
System.Security.Cryptography.X509Certificates.dll
System.Security.Cryptography.Xml.dll
System.Security.Permissions.dll
System.Security.Principal.Windows.dll
System.Security.Principal.dll
System.Security.SecureString.dll
System.Security.dll
System.ServiceModel.Duplex.dll
System.ServiceModel.Http.dll
System.ServiceModel.NetTcp.dll
System.ServiceModel.Primitives.dll
System.ServiceModel.Security.dll
System.ServiceModel.Syndication.dll
System.ServiceModel.Web.dll
System.ServiceModel.dll
System.ServiceProcess.ServiceController.dll
System.ServiceProcess.dll
System.Text.Encoding.CodePages.dll
System.Text.Encoding.Extensions.dll
System.Text.Encoding.dll
System.Text.Encodings.Web.dll
System.Text.Json.dll
System.Text.RegularExpressions.dll
System.Threading.AccessControl.dll
System.Threading.Channels.dll
System.Threading.Overlapped.dll
System.Threading.Tasks.Dataflow.dll
System.Threading.Tasks.Extensions.dll
System.Threading.Tasks.Parallel.dll
System.Threading.Tasks.dll
System.Threading.Thread.dll
System.Threading.ThreadPool.dll
System.Threading.Timer.dll
System.Threading.dll
System.Transactions.Local.dll
System.Transactions.dll
System.ValueTuple.dll
System.Web.HttpUtility.dll
System.Web.dll
System.Windows.Extensions.dll
System.Windows.dll
System.Xml.Linq.dll
System.Xml.ReaderWriter.dll
System.Xml.Serialization.dll
System.Xml.XDocument.dll
System.Xml.XPath.XDocument.dll
System.Xml.XPath.dll
System.Xml.XmlDocument.dll
System.Xml.XmlSerializer.dll
System.Xml.dll
System.dll
ThirdPartyNotices.txt
WindowsBase.dll
createdump
cs
de
en-US
es
fr
it
ja
ko
libSystem.IO.Compression.Native.a
libSystem.IO.Compression.Native.so
libSystem.IO.Ports.Native.so
libSystem.Native.a
libSystem.Native.so
libSystem.Net.Security.Native.a
libSystem.Net.Security.Native.so
libSystem.Security.Cryptography.Native.OpenSsl.a
libSystem.Security.Cryptography.Native.OpenSsl.so
libclrjit.so
libcoreclr.so
libcoreclrtraceptprovider.so
libdbgshim.so
libhostfxr.so
libhostpolicy.so
libmi.so
libmscordaccore.so
libmscordbi.so
libpsl-native.so
libpsrpclient.so
mscorlib.dll
netstandard.dll
pl
pt-BR
pwsh
pwsh.deps.json
pwsh.dll
pwsh.pdb
pwsh.runtimeconfig.json
pwsh.xml
ref
ru
tr
zh-Hans
zh-Hant
./32/libnvidia-opencl.so.470.63.01
./LICENSE
./libGLESv1_CM.so.1.2.0
./.manifest
./nvidia-xconfig
./makeself-help-script.sh
./nvidia-settings.1.gz
./libGLESv2_nvidia.so.470.63.01
./nvidia-smi
./nvidia-application-profiles-470.63.01-key-documentation
./libnvidia-gtk2.so.470.63.01
./nvidia_icd.json
./libEGL.so.470.63.01
./nvidia-debugdump
./nvidia-bug-report.sh
./nvidia-modprobe.1.gz
./README.txt
./nvidia-xconfig.1.gz
./nvidia-cuda-mps-control
./nvidia-cuda-mps-control.1.gz
./libEGL.so.1.1.0
./10_nvidia.json
./mkprecompiled
./libnvidia-opticalflow.so.470.63.01
./libnvidia-eglcore.so.470.63.01
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/createdump
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.IO.Compression.Native.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.IO.Ports.Native.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.Native.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.Net.Security.Native.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.Security.Cryptography.Native.OpenSsl.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libclrjit.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libcoreclr.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libcoreclrtraceptprovider.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libdbgshim.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libhostfxr.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libhostpolicy.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmi.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmscordaccore.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmscordbi.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libpsl-native.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libpsrpclient.so
shrinking /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/pwsh
patching script interpreter paths in /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4
checking for references to /build/ in /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4...
./nvngx.dll
./libvdpau_nvidia.so.470.63.01
automatically fixing dependencies for ELF files
./nvidia-installer.1.gz
./nvidia.icd
./libnvidia-glsi.so.470.63.01
./libnvidia-ngx.so.470.63.01
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/createdump
./libnvidia-tls.so.470.63.01
./libnvidia-glcore.so.470.63.01
  libmscordaccore.so -> found: /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmscordaccore.so
./libnvidia-opencl.so.470.63.01
./nvidia_layers.json
./nvidia-smi.1.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1628025678 of file ./nvidia-bug-report.sh
patching sources
configuring
no configure script, doing nothing
building
Building linux driver against kernel: /nix/store/q3mphxa6c15iwgfks5951scwxf5wl2q2-linux-5.10.64-dev
make[1]: Entering directory '/nix/store/q3mphxa6c15iwgfks5951scwxf5wl2q2-linux-5.10.64-dev/lib/modules/5.10.64/source'
make[2]: Entering directory '/nix/store/q3mphxa6c15iwgfks5951scwxf5wl2q2-linux-5.10.64-dev/lib/modules/5.10.64/build'
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell:/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.IO.Compression.Native.so
  libz.so.1 -> found: /nix/store/dc3r2nbhckwn41hq5vaxxbj7z0lqdwb1-zlib-1.2.11/lib/libz.so.1
setting RPATH to: /nix/store/dc3r2nbhckwn41hq5vaxxbj7z0lqdwb1-zlib-1.2.11/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.IO.Ports.Native.so
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.Native.so
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.Net.Security.Native.so
  libgssapi_krb5.so.2 -> found: /nix/store/ih39zm5yn0j703spp6drv7h028dl1wim-libkrb5-1.18/lib/libgssapi_krb5.so.2
setting RPATH to: /nix/store/ih39zm5yn0j703spp6drv7h028dl1wim-libkrb5-1.18/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libSystem.Security.Cryptography.Native.OpenSsl.so
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libclrjit.so
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libcoreclr.so
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libcoreclrtraceptprovider.so
  liblttng-ust.so.0 -> not found!
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libdbgshim.so
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libhostfxr.so
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libhostpolicy.so
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmi.so
  libpam.so.0 -> found: /nix/store/zzbfh3ffwzmhawywb32l49vvq25cdny5-linux-pam-1.5.1/lib/libpam.so.0
  libssl.so.1.1 -> found: /nix/store/5vpznrb6jl5zsn9vgy2zcp9mafncnhwp-openssl-1.1.1l/lib/libssl.so.1.1
  libcrypto.so.1.1 -> found: /nix/store/5vpznrb6jl5zsn9vgy2zcp9mafncnhwp-openssl-1.1.1l/lib/libcrypto.so.1.1
setting RPATH to: /nix/store/zzbfh3ffwzmhawywb32l49vvq25cdny5-linux-pam-1.5.1/lib:/nix/store/5vpznrb6jl5zsn9vgy2zcp9mafncnhwp-openssl-1.1.1l/lib:/nix/store/5vpznrb6jl5zsn9vgy2zcp9mafncnhwp-openssl-1.1.1l/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmscordaccore.so
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmscordbi.so
  libmscordaccore.so -> found: /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmscordaccore.so
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell:/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libpsl-native.so
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libpsrpclient.so
  libmi.so -> found: /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libmi.so
setting RPATH to: /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell
searching for dependencies of /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/pwsh
  libstdc++.so.6 -> found: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib
autoPatchelfHook could not satisfy dependency liblttng-ust.so.0 wanted by /nix/store/9g40xmzd8x72f1zis49dx7lps5adhihz-powershell-7.1.4/share/powershell/libcoreclrtraceptprovider.so
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
error: builder for '/nix/store/84yx0bkxjx5l736vzgngcmbwhgls201a-powershell-7.1.4.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/d9lvcnwpsmiy7zialp88hl4inki7bi61-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/27h1pmcgmvyh7mgpn89ipfnpdksxqq6b-nixos-system-lnv-nixos-21.11pre315021.bcd607489d7.drv' failed to build
````
