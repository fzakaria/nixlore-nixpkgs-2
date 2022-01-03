From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 19:56:37 +0000
Message-ID: <153364.c1004321063@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004321063
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got the following error when pressing the `+` button:
```
Pinta: System.Reflection.TargetInvocationException: Exception has been thrown by the target of an invocation.
 ---> System.ArgumentOutOfRangeException: Index was out of range. Must be non-negative and less than the size of the collection. (Parameter 'index')
   at System.Collections.Generic.List`1.get_Item(Int32 index)
   at Pinta.Core.DocumentLayers.get_CurrentUserLayer() in /build/source/Pinta.Core/Classes/DocumentLayers.cs:line 35
   at Pinta.Gui.Widgets.LayersListWidget.HandleLayerSelected(Object o, EventArgs e) in /build/source/Pinta.Gui.Widgets/Widgets/Layers/LayersListWidget.cs:line 155
   --- End of inner exception stack trace ---
   at System.RuntimeMethodHandle.InvokeMethod(Object target, Span`1& arguments, Signature sig, Boolean constructor, Boolean wrapExceptions)
   at System.Reflection.RuntimeMethodInfo.Invoke(Object obj, BindingFlags invokeAttr, Binder binder, Object[] parameters, CultureInfo culture)
   at System.Delegate.DynamicInvokeImpl(Object[] args)
   at GLib.Signal.ClosureInvokedCB(Object o, ClosureInvokedArgs args)
   at GLib.SignalClosure.MarshalCallback(IntPtr raw_closure, IntPtr return_val, UInt32 n_param_vals, IntPtr param_values, IntPtr invocation_hint, IntPtr marshal_data)
```
Although I can't seem to reproduce it now.
